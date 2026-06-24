import React from 'react';
import { Search, X } from 'lucide-react';
import './SearchBar.css';

export default function SearchBar({ value, onChange, placeholder = "Поиск..." }) {
    return (
        <div className="search-bar-container">
            <Search className="search-icon" size={20} />
            <input 
                type="text" 
                className="search-input"
                placeholder={placeholder}
                value={value}
                onChange={(e) => onChange(e.target.value)}
            />
            {value && (
                <X 
                    className="clear-icon" 
                    size={18} 
                    onClick={() => onChange('')} 
                />
            )}
        </div>
    );
}