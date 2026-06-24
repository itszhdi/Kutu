import React, { useEffect, useRef, useState } from "react";
import { FaceMesh, FACEMESH_TESSELATION } from "@mediapipe/face_mesh";
import { Camera } from "@mediapipe/camera_utils";
import * as drawingUtils from "@mediapipe/drawing_utils";

function FaceAnalyzer() {
  const inputVideoRef = useRef(null);
  const displayCanvasRef = useRef(null);
  const uiOverlayRef = useRef(null);
  
  const [feedback, setFeedback] = useState("Поиск лица...");
  const [isAligned, setIsAligned] = useState(false);
  const [hasFace, setHasFace] = useState(false);

  const lastFeedbackRef = useRef("");
  const historyRef = useRef([]); 

  useEffect(() => {
    const faceMesh = new FaceMesh({
      locateFile: (file) => `https://cdn.jsdelivr.net/npm/@mediapipe/face_mesh/${file}`,
    });

    faceMesh.setOptions({
      maxNumFaces: 1,
      refineLandmarks: true,
      minDetectionConfidence: 0.6,
      minTrackingConfidence: 0.6,
    });

    faceMesh.onResults((results) => {
      if (!displayCanvasRef.current) return;
      
      const canvas = displayCanvasRef.current;
      const videoWidth = results.image.width;
      const videoHeight = results.image.height;

      if (canvas.width !== videoWidth || canvas.height !== videoHeight) {
        canvas.width = videoWidth;
        canvas.height = videoHeight;
      }

      const ctx = canvas.getContext("2d", { willReadFrequently: true });
      ctx.save();
      ctx.clearRect(0, 0, videoWidth, videoHeight);
      
      ctx.translate(videoWidth, 0);
      ctx.scale(-1, 1);
      
      ctx.drawImage(results.image, 0, 0, videoWidth, videoHeight);

      if (results.multiFaceLandmarks && results.multiFaceLandmarks.length > 0) {
        setHasFace(true);
        const landmarks = results.multiFaceLandmarks[0];
        
        analyzePosition(landmarks, videoWidth, videoHeight, ctx);

        drawingUtils.drawConnectors(ctx, landmarks, FACEMESH_TESSELATION, {
          color: "rgba(255, 255, 255, 0.4)",
          lineWidth: 1,
        });

      } else {
        setHasFace(false);
        updateFeedback("Лицо не найдено", false);
        historyRef.current = []; 
      }
      
      ctx.restore();
    });

       const camera = new Camera(inputVideoRef.current, {

      onFrame: async () => {

        await faceMesh.send({ image: inputVideoRef.current });

      },

      width: 1280,

      height: 720,

    });

    camera.start();



    window.triggerCapture = () => {

      const video = inputVideoRef.current;

      if (video) {

        const tempCanvas = document.createElement("canvas");

        tempCanvas.width = video.videoWidth;

        tempCanvas.height = video.videoHeight;

        const ctx = tempCanvas.getContext("2d");

       

        ctx.translate(tempCanvas.width, 0);

        ctx.scale(-1, 1);

        ctx.drawImage(video, 0, 0, tempCanvas.width, tempCanvas.height);

       

        const dataUrl = tempCanvas.toDataURL("image/jpeg", 0.9);

        if (window.flutter_inappwebview) {

          window.flutter_inappwebview.callHandler('onPhotoTaken', dataUrl);

        }

      }

    };



    return () => camera.stop();

  }, []);

  // --- ФУНКЦИИ АНАЛИЗА ЦВЕТА ---

  const getRegionColor = (ctx, landmark, width, height, size = 9) => {
    const x = Math.floor((1 - landmark.x) * width); 
    const y = Math.floor(landmark.y * height);
    
    const half = Math.floor(size / 2);
    const safeX = Math.max(0, Math.min(x - half, width - size));
    const safeY = Math.max(0, Math.min(y - half, height - size));

    const imgData = ctx.getImageData(safeX, safeY, size, size).data;
    let r = 0, g = 0, b = 0;
    const count = size * size;

    for (let i = 0; i < imgData.length; i += 4) {
      r += imgData[i];
      g += imgData[i + 1];
      b += imgData[i + 2];
    }
    return { r: r / count, g: g / count, b: b / count };
  };

  const rgbToHsv = ({ r, g, b }) => {
    r /= 255; g /= 255; b /= 255;
    const max = Math.max(r, g, b), min = Math.min(r, g, b);
    let h, s, v = max;
    const d = max - min;
    s = max === 0 ? 0 : d / max;
    if (max === min) h = 0;
    else {
      switch (max) {
        case r: h = (g - b) / d + (g < b ? 6 : 0); break;
        case g: h = (b - r) / d + 2; break;
        case b: h = (r - g) / d + 4; break;
      }
      h /= 6;
    }
    return { h: h * 360, s, v };
  };

  // --- АЛГОРИТМ ПОИСКА ОПРАВЫ ОЧКОВ (Edge Detection) ---
  const detectGlassesFrame = (ctx, landmarks, width, height) => {
    // Сканируем вертикальную линию по переносице (от межбровья до середины носа)
    const topNose = landmarks[168]; 
    const midNose = landmarks[195];

    const x = Math.floor((1 - topNose.x) * width);
    const y1 = Math.floor(topNose.y * height);
    const y2 = Math.floor(midNose.y * height);

    if (y2 <= y1 || y2 - y1 < 10) return false;

    const dist = y2 - y1;
    // Берем полоску пикселей шириной 3px и высотой dist
    const imgData = ctx.getImageData(x - 1, y1, 3, dist).data;

    let maxContrast = 0;
    let prevLuminance = null;

    // Идем сверху вниз и ищем резкий перепад яркости (оправу)
    for (let i = 0; i < dist; i++) {
      const idx = i * 3 * 4;
      if (idx + 8 >= imgData.length) break;

      // Усредняем 3 пикселя по горизонтали
      const r = (imgData[idx] + imgData[idx+4] + imgData[idx+8]) / 3;
      const g = (imgData[idx+1] + imgData[idx+5] + imgData[idx+9]) / 3;
      const b = (imgData[idx+2] + imgData[idx+6] + imgData[idx+10]) / 3;

      // Формула яркости
      const luminance = 0.299 * r + 0.587 * g + 0.114 * b;

      if (prevLuminance !== null) {
        const contrast = Math.abs(luminance - prevLuminance);
        if (contrast > maxContrast) maxContrast = contrast;
      }
      prevLuminance = luminance;
    }

    // Если перепад яркости больше 25 — значит на носу лежит оправа очков.
    // Если кожа чистая — перепад будет плавным (около 5-15).
    return maxContrast > 28; 
  };


  // --- ЭВРИСТИКА ПЕРЕКРЫТИЙ ---
  const detectOcclusions = (landmarks, ctx, width, height) => {
    const foreheadColor = getRegionColor(ctx, landmarks[10], width, height, 11);
    const chinColor = getRegionColor(ctx, landmarks[152], width, height, 11);
    const leftUnderEyeColor = getRegionColor(ctx, landmarks[111], width, height, 9);
    const rightUnderEyeColor = getRegionColor(ctx, landmarks[340], width, height, 9);

    const foreheadHsv = rgbToHsv(foreheadColor);
    const chinHsv = rgbToHsv(chinColor);
    const leftUnderEyeHsv = rgbToHsv(leftUnderEyeColor);
    const rightUnderEyeHsv = rgbToHsv(rightUnderEyeColor);

    // 1. ПРОВЕРКА НА ТЕМНЫЕ ОЧКИ (Кожа под глазами аномально темная)
    if (leftUnderEyeHsv.v < foreheadHsv.v * 0.45 && rightUnderEyeHsv.v < foreheadHsv.v * 0.45) {
      return "dark_glasses";
    }

    // 2. ПРОВЕРКА НА МАСКУ (Отличие цвета или насыщенности подбородка от лба)
    const hueDiff = Math.abs(foreheadHsv.h - chinHsv.h);
    const normalizedHueDiff = Math.min(hueDiff, 360 - hueDiff);
    const satDiff = Math.abs(foreheadHsv.s - chinHsv.s);
    
    // Также проверяем, не стала ли нижняя часть лица абсолютно белой (светлая маска) или черной
    const isChinTooBrightOrDark = chinHsv.v < 0.2 || chinHsv.v > 0.9;

    if (normalizedHueDiff > 35 || satDiff > 0.35 || isChinTooBrightOrDark) {
      return "mask";
    }

    // 3. ПРОВЕРКА НА ОЧКИ ДЛЯ ЗРЕНИЯ (Новый надежный алгоритм сканирования оправы)
    const hasGlassesFrame = detectGlassesFrame(ctx, landmarks, width, height);
    if (hasGlassesFrame) {
      return "glasses";
    }

    return "clear";
  };


  // --- ЛОГИКА ПОЗИЦИОНИРОВАНИЯ ---
  const analyzePosition = (landmarks, videoWidth, videoHeight, ctx) => {
    const nose = landmarks[1];
    const leftCheek = landmarks[234];
    const rightCheek = landmarks[454];

    const centerX = nose.x;
    const centerY = nose.y;
    const faceWidth = Math.abs(rightCheek.x - leftCheek.x);

    const TARGET_X = 0.5;
    const TARGET_Y = 0.5;
    const TOLERANCE_X = 0.1;
    const TOLERANCE_Y = 0.15;
    const MIN_FACE_WIDTH = 0.25;
    const MAX_FACE_WIDTH = 0.60;

    let message = "";
    let isGood = false;

    if (faceWidth < MIN_FACE_WIDTH) { message = "Подойдите ближе"; }
    else if (faceWidth > MAX_FACE_WIDTH) { message = "Отойдите немного назад"; }
    else if (centerX < TARGET_X - TOLERANCE_X) { message = "Сдвиньтесь влево"; }
    else if (centerX > TARGET_X + TOLERANCE_X) { message = "Сдвиньтесь вправо"; }
    else if (centerY < TARGET_Y - TOLERANCE_Y) { message = "Опустите камеру ниже"; }
    else if (centerY > TARGET_Y + TOLERANCE_Y) { message = "Поднимите камеру выше"; }
    else {
      // Анализ перекрытий
      const currentStatus = detectOcclusions(landmarks, ctx, videoWidth, videoHeight);
      
      // Сглаживание результатов (Debouncing - 15 кадров)
      historyRef.current.push(currentStatus);
      if (historyRef.current.length > 15) historyRef.current.shift();

      const counts = historyRef.current.reduce((acc, val) => { acc[val] = (acc[val] || 0) + 1; return acc; }, {});
      const smoothedStatus = Object.keys(counts).reduce((a, b) => counts[a] > counts[b] ? a : b);

      if (smoothedStatus === "mask") { message = "Пожалуйста, снимите маску"; }
      else if (smoothedStatus === "dark_glasses") { message = "Пожалуйста, снимите темные очки"; }
      else if (smoothedStatus === "glasses") { message = "Пожалуйста, снимите очки для зрения"; }
      else {
        message = "";
        isGood = true;
      }
    }

    updateFeedback(message, isGood);
    moveUIAboveHead(landmarks, videoWidth, videoHeight);
  };

  const updateFeedback = (newMessage, newStatus) => {
    if (lastFeedbackRef.current !== newMessage) {
      setFeedback(newMessage);
      setIsAligned(newStatus);
      lastFeedbackRef.current = newMessage;
    }
  };

  const moveUIAboveHead = (landmarks, videoWidth, videoHeight) => {
    if (!uiOverlayRef.current) return;
    const forehead = landmarks[10];
    const chin = landmarks[152];
    const faceHeight = Math.abs(chin.y - forehead.y);
    const targetY = forehead.y - (faceHeight * 0.35);

    const sw = window.innerWidth;
    const sh = window.innerHeight;
    const scale = Math.max(sw / videoWidth, sh / videoHeight);
    
    const dw = videoWidth * scale;
    const dh = videoHeight * scale;
    const offsetX = (sw - dw) / 2;
    const offsetY = (sh - dh) / 2;

    const mirroredX = 1 - forehead.x;
    const screenX = offsetX + (mirroredX * dw);
    const screenY = offsetY + (targetY * dh);

    uiOverlayRef.current.style.left = `${screenX}px`;
    uiOverlayRef.current.style.top = `${screenY}px`;
  };

  return (
    <div style={{ position: "fixed", top: 0, left: 0, width: "100vw", height: "100vh", backgroundColor: "black", overflow: "hidden" }}>
      <video ref={inputVideoRef} style={{ display: "none" }} playsInline muted autoPlay />
      <canvas ref={displayCanvasRef} style={{ width: '100%', height: '100%', objectFit: 'cover' }} />

      <div 
        ref={uiOverlayRef}
        style={{
          position: "absolute",
          pointerEvents: "none",
          transform: "translate(-50%, -100%)", 
          display: hasFace ? "flex" : "none",
          flexDirection: "column",
          alignItems: "center",
          justifyContent: "center",
          transition: "opacity 0.2s ease"
        }}
      >
        {isAligned ? (
          <div style={{ width: "60px", height: "60px", borderRadius: "50%", backgroundColor: "rgba(119, 156, 227, 1)", display: "flex", alignItems: "center", justifyContent: "center", boxShadow: "0 4px 15px rgba(119, 156, 227, 0.5)", animation: "popIn 0.3s cubic-bezier(0.175, 0.885, 0.32, 1.275)"}}>
            <svg width="30" height="30" viewBox="0 0 24 24" fill="none" stroke="white" strokeWidth="3" strokeLinecap="round" strokeLinejoin="round">
              <polyline points="20 6 9 17 4 12"></polyline>
            </svg>
          </div>
        ) : (
          <div style={{ backgroundColor: "rgba(0, 0, 0, 0.7)", color: "white", padding: "8px 16px", borderRadius: "20px", fontSize: "14px", fontWeight: "500", textAlign: "center", backdropFilter: "blur(4px)", whiteSpace: "nowrap" }}>
            {feedback}
          </div>
        )}
      </div>

      {!hasFace && (
         <div style={{ position: "absolute", top: "50%", left: "50%", transform: "translate(-50%, -50%)", color: "white", backgroundColor: "rgba(0,0,0,0.6)", padding: "10px 20px", borderRadius: "20px", fontSize: "16px" }}>
            Поиск лица...
         </div>
      )}

      <style>{`
        @keyframes popIn {
          0% { transform: scale(0); opacity: 0; }
          100% { transform: scale(1); opacity: 1; }
        }
      `}</style>
    </div>
  );
}

export default FaceAnalyzer;