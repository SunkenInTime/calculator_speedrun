import 'dart:developer';

import 'package:calculator_speedrun/const/operations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CalculatorState {
  double result;

  String currentNumber;

  List<double> numbers;
  List<OperationType> operations;

  bool showAnswers;
  double answer;

  CalculatorState({
    this.result = 0.0,
    this.currentNumber = "",
    this.numbers = const [],
    this.operations = const [],
    this.showAnswers = false,
    this.answer = 0.0,
  });

  CalculatorState copyWith({
    double? result,
    String? currentNumber,
    List<double>? numbers,
    List<OperationType>? operations,
    bool? showAnswers,
    double? answer,
  }) {
    return CalculatorState(
      result: result ?? this.result,
      currentNumber: currentNumber ?? this.currentNumber,
      numbers: numbers ?? this.numbers,
      operations: operations ?? this.operations,
      showAnswers: showAnswers ?? this.showAnswers,
      answer: answer ?? this.answer,
    );
  }
}

final calculatorProvider =
    NotifierProvider<CalculatorProvider, CalculatorState>(
      CalculatorProvider.new,
    );

class CalculatorProvider extends Notifier<CalculatorState> {
  @override
  CalculatorState build() {
    return CalculatorState();
  }

  void appendInput(ButtonType input) {
    // You don't chain two operations together

    final bool isOperation = Operations.operations.any(
      (value) => value == input,
    );

    if (isOperation) {
      if (state.currentNumber.isEmpty) return;

      //Todo embed a try catch around this
      final double newNumber = double.tryParse(state.currentNumber)!;

      state = state.copyWith(
        operations: [
          ...state.operations,
          Operations.buttonTypeToOperationType[input]!,
        ],
        currentNumber: "",
        numbers: [...state.numbers, newNumber],
        showAnswers: false,
      );
    } else {
      //
      state = state.copyWith(
        currentNumber: state.currentNumber + Operations.buttonLabels[input]!,
        showAnswers: false,
      );
    }
  }

  void removeInput() {
    try {
      if (state.currentNumber.isNotEmpty) {
        state = state.copyWith(
          currentNumber: state.currentNumber.substring(
            0,
            state.currentNumber.length - 1,
          ),
        );
      } else {
        log("Removing last operation and number");
        final newOperations = [...state.operations];
        final newNumbers = [...state.numbers];

        if (newNumbers.isEmpty) return;
        final newCurrent = newNumbers.removeLast().toString();
        newOperations.removeLast();
        state = state.copyWith(
          operations: newOperations,
          currentNumber: newCurrent,
          numbers: newNumbers,
        );
      }
    } catch (e) {
      log("Error removing input: $e");
    }
  }

  void clearInput() {
    state = CalculatorState();
  }

  //TODO: Will do later

  void evaluateInput() {
    //figure out the heirarchy of stuff
    if (state.currentNumber.isEmpty) return;

    final double newNumber = double.tryParse(state.currentNumber)!;

    List<double> numbers = [...state.numbers, newNumber];

    List<OperationType> operations = [...state.operations];

    //

    // Make it work first

    // Two passes the first pass is multiplication and division

    for (int index = 0; index < operations.length; index++) {
      final operationType = operations[index];

      if (index >= numbers.length - 1) break;

      if (operationType == OperationType.multiplication ||
          operationType == OperationType.division) {
        double ans = 0;

        switch (operationType) {
          case OperationType.multiplication:
            ans = numbers[index] * numbers[index + 1];
          case OperationType.division:
            ans = numbers[index] / numbers[index + 1];
          case OperationType.addition:
          case OperationType.subtraction:
            continue;
        }

        numbers[index] = ans;
        numbers.removeAt(index + 1);
        operations.removeAt(index);
        index--;
        // After we
      }
    }

    for (int index = 0; index < operations.length; index++) {
      final operationType = operations[index];

      if (index >= numbers.length - 1) break;

      if (operationType == OperationType.addition ||
          operationType == OperationType.subtraction) {
        double ans = 0;

        switch (operationType) {
          case OperationType.addition:
            ans = numbers[index] + numbers[index + 1];
          case OperationType.subtraction:
            ans = numbers[index] - numbers[index + 1];
          default:
            continue;
        }

        numbers[index] = ans;
        numbers.removeAt(index + 1);
        operations.removeAt(index);
        index--;
        // After we
      }
    }
    state = state.copyWith(showAnswers: true, answer: numbers[0]);
    log("Final result: ${numbers[0]}");
  }

  String convertToString() {
    String result = "";

    for (final (int index, double number) in state.numbers.indexed) {
      final currentNumber = number;
      result += currentNumber.toString();

      if (index < state.operations.length) {
        final operation = state.operations[index];

        final buttonType = Operations.operationTypeToButtonType[operation]!;

        result += Operations.buttonLabels[buttonType]!;
      }
    }

    return result;
  }
}
