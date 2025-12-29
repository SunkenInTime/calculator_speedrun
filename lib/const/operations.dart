class Operations {
  static const List<int> numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 0];

  static const Map<ButtonType, String> buttonLabels = {
    ButtonType.numberOne: "1",
    ButtonType.numberTwo: "2",
    ButtonType.numberThree: "3",
    ButtonType.numberFour: "4",
    ButtonType.numberFive: "5",
    ButtonType.numberSix: "6",
    ButtonType.numberSeven: "7",
    ButtonType.numberEight: "8",
    ButtonType.numberNine: "9",
    ButtonType.numberZero: "0",
    ButtonType.addition: "+",
    ButtonType.subtraction: "-",
    ButtonType.multiplication: "×",
    ButtonType.division: "÷",
    ButtonType.symbolDecimal: ".",
    ButtonType.equals: "=",
    ButtonType.empty: " ",
  };

  static const List<ButtonType> orderButtons = [
    ButtonType.numberSeven,
    ButtonType.numberEight,
    ButtonType.numberNine,
    ButtonType.division,

    ButtonType.numberFour,
    ButtonType.numberFive,
    ButtonType.numberSix,
    ButtonType.multiplication,

    ButtonType.numberOne,
    ButtonType.numberTwo,
    ButtonType.numberThree,
    ButtonType.subtraction,

    ButtonType.symbolDecimal,
    ButtonType.numberZero,
    ButtonType.equals,
    ButtonType.addition,
  ];

  static const List<ButtonType> operations = [
    ButtonType.addition,
    ButtonType.subtraction,
    ButtonType.division,
    ButtonType.multiplication,
  ];

  static const Map<ButtonType, OperationType> buttonTypeToOperationType = {
    ButtonType.addition: OperationType.addition,
    ButtonType.subtraction: OperationType.subtraction,
    ButtonType.multiplication: OperationType.multiplication,
    ButtonType.division: OperationType.division,
  };

  static const Map<OperationType, ButtonType> operationTypeToButtonType = {
    OperationType.addition: ButtonType.addition,
    OperationType.subtraction: ButtonType.subtraction,
    OperationType.multiplication: ButtonType.multiplication,
    OperationType.division: ButtonType.division,
  };
}

enum OperationType { addition, subtraction, multiplication, division }

enum ButtonType {
  numberOne,
  numberTwo,
  numberThree,
  numberFour,
  numberFive,
  numberSix,
  numberSeven,
  numberEight,
  numberNine,
  numberZero,
  symbolDecimal,
  addition,
  subtraction,
  multiplication,
  division,
  equals,
  empty,
}
