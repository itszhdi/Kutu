import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:kutu_frontend/features/account/UI/bloc/account_bloc.dart';
import 'package:kutu_frontend/shared/widgets/custom_text_field.dart';
import 'package:kutu_frontend/shared/widgets/main_button.dart';
import 'package:kutu_frontend/shared/widgets/frosted_glass_card.dart';
import 'package:kutu_frontend/shared/widgets/navigation_button.dart';
import 'package:kutu_frontend/shared/widgets/custom_dropdown_field.dart';
import 'package:kutu_frontend/generated/l10n.dart';

class ChangePersonalInfoView extends StatefulWidget {
  final String? initialName;
  final String? initialGender;

  const ChangePersonalInfoView({
    super.key,
    this.initialName,
    this.initialGender,
  });

  @override
  State<ChangePersonalInfoView> createState() => _ChangePersonalInfoViewState();
}

class _ChangePersonalInfoViewState extends State<ChangePersonalInfoView> {
  late final TextEditingController _nameController;
  late final TextEditingController _birthDateController;

  String? _selectedGender;
  DateTime? _selectedDate;
  List<String> _genderOptions = [];

  @override
  void initState() {
    super.initState();
    final currentUser = context.read<AccountBloc>().state.user;

    _nameController = TextEditingController(
      text: widget.initialName ?? currentUser?.username ?? '',
    );

    _birthDateController = TextEditingController();

    _selectedGender = widget.initialGender ?? currentUser?.sex;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final s = S.of(context);
    _genderOptions = [
      s.genderMale,
      s.genderFemale,
      // s.genderOther
    ];
    if (_selectedGender == null && widget.initialGender != null) {
      _selectedGender = widget.initialGender;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _birthDateController.dispose();
    super.dispose();
  }

  /// Логика выбора даты
  Future<void> _pickDate() async {
    // Скрываем клавиатуру, если она открыта на поле имени
    FocusScope.of(context).unfocus();

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime(2000, 1, 1),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      locale: const Locale("ru", "RU"), // Можно задать локаль календаря
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: Theme.of(context).colorScheme.onSurface,
              onPrimary: Theme.of(context).colorScheme.surface,
              onSurface: Theme.of(context).colorScheme.onSurface,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        _selectedDate = picked;
        _birthDateController.text = DateFormat('dd.MM.yyyy').format(picked);
      });
    }
  }

  void _onSave() {
    // Отправляем эвент в Блок
    context.read<AccountBloc>().add(
      AccountInfoUpdated(
        username: _nameController.text.isNotEmpty ? _nameController.text : null,
        birthDate: _selectedDate, // Передаем DateTime
        sex: _selectedGender,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return Stack(
      children: [
        // Слушатель состояний для показа SnackBar и навигации
        BlocListener<AccountBloc, AccountState>(
          listenWhen: (previous, current) {
            return current.lastAction == AccountAction.updateInfo;
          },
          listener: (context, state) {
            if (state.status == AccountStatus.success) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.actionMessage ?? s.accountDataUpdated),
                  backgroundColor: Theme.of(context).colorScheme.onSurface,
                ),
              );
              context.pop(); // Возвращаемся назад после успешного сохранения
            }
            if (state.status == AccountStatus.failure) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.errorMessage ?? s.updateErrorDefault),
                  backgroundColor: Theme.of(context).colorScheme.error,
                ),
              );
            }
          },
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(top: 150, bottom: 20),
            child: FrostedGlassCard(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 55.0,
                  horizontal: 30.0,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      s.personalDataTitle,
                      style: Theme.of(context).textTheme.displayMedium,
                    ),
                    const SizedBox(height: 60),

                    // --- Поле Имени ---
                    CustomTextField(
                      labelText: s.nameFieldLabel,
                      controller: _nameController,
                    ),
                    const SizedBox(height: 16),

                    // --- Поле Даты Рождения ---
                    // GestureDetector ловит нажатие
                    GestureDetector(
                      onTap: _pickDate,
                      child: AbsorbPointer(
                        // AbsorbPointer запрещает CustomTextField получать фокус и открывать клавиатуру
                        child: CustomTextField(
                          labelText: s.dateOfBirthLabel,
                          controller: _birthDateController,
                          // readOnly: true, // Можно добавить для верности, но AbsorbPointer делает всю работу
                          suffix: Icon(
                            Icons.calendar_today,
                            size: 20,
                            color: Theme.of(context).colorScheme.onSurface,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // --- Выбор Пола ---
                    CustomDropdownField(
                      labelText: s.sexFieldLabel,
                      value: _selectedGender,
                      items: _genderOptions,
                      onChanged: (newValue) {
                        setState(() {
                          _selectedGender = newValue;
                        });
                      },
                    ),
                    const SizedBox(height: 100),

                    // --- Кнопка Сохранить ---
                    BlocBuilder<AccountBloc, AccountState>(
                      builder: (context, state) {
                        final isLoading =
                            state.status == AccountStatus.loading &&
                            state.lastAction == AccountAction.updateInfo;

                        return SizedBox(
                          width: double.infinity,
                          child: MainButton(
                            text: s.saveButton,
                            isLoading: isLoading,
                            onPressed: _onSave,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),

        // Кнопка Назад
        Positioned(
          top: 0,
          left: 0,
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(left: 20.0, top: 10.0),
              child: NavigationButton(onPressed: () => context.pop()),
            ),
          ),
        ),
      ],
    );
  }
}
