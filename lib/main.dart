import 'package:calculator_speedrun/const/operations.dart';
import 'package:calculator_speedrun/providers/calculator_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  runApp(ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // return MaterialApp(
    //   title: 'Flutter Demo',
    //   theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
    //   home: const MyHomePage(title: 'Flutter Demo Home Page'),
    // );

    return ShadApp.custom(
      themeMode: ThemeMode.dark,
      darkTheme: ShadThemeData(
        brightness: Brightness.dark,
        colorScheme: const ShadSlateColorScheme.dark(),
      ),

      appBuilder: (context) {
        return MaterialApp(
          theme: Theme.of(context),

          // home: const MyHomePage(title: 'Flutter Demo Home Page'),
          builder: (context, child) {
            return ShadAppBuilder(child: MyHomePage(title: "sigma"));
          },
        );
      },
    );
  }
}

final stringRepresentationProvider = Provider<String>((ref) {
  final myState = ref.watch(calculatorProvider);
  String result = "";

  if (myState.showAnswers) {
    return myState.answer.toString();
  }

  for (final (int index, double number) in myState.numbers.indexed) {
    result += number.toString();

    if (index < myState.operations.length) {
      final operation = myState.operations[index];
      final buttonType = Operations.operationTypeToButtonType[operation]!;
      result += Operations.buttonLabels[buttonType]!;
    }
  }

  return result + myState.currentNumber;
});

class MyHomePage extends ConsumerStatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  ConsumerState<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends ConsumerState<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("Sigma Calculator"),
      ),
      body: Scaffold(
        body: Column(
          children: [
            SizedBox(
              height: 200,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: FittedBox(
                  child: Text(
                    ref.watch(stringRepresentationProvider),
                    style: ShadTheme.of(context).textTheme.h1Large,
                  ),
                ),
              ),
            ),

            Padding(
              padding: EdgeInsetsGeometry.all(8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                spacing: 8,
                children: [
                  ShadIconButton(
                    icon: Text("C"),
                    onPressed: () {
                      ref.read(calculatorProvider.notifier).clearInput();
                    },
                  ),

                  ShadIconButton(
                    icon: Icon(LucideIcons.delete),
                    onPressed: () {
                      ref.read(calculatorProvider.notifier).removeInput();
                    },
                  ),
                ],
              ),
            ),
            Flexible(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  const gridCols = 4;
                  final gridWidth = constraints.maxWidth;
                  final gridHeight = constraints.maxHeight;
                  final gridRows =
                      (Operations.orderButtons.length + gridCols - 1) ~/
                      gridCols;

                  // Make grid cells fit exactly in the available height
                  final childAspectRatio =
                      (gridWidth / gridCols) / (gridHeight / gridRows);

                  return GridView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    padding: EdgeInsets.zero,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: gridCols,
                      childAspectRatio: childAspectRatio,
                    ),
                    itemCount: Operations.orderButtons.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: ShadIconButton(
                          icon: Text(
                            Operations.buttonLabels[Operations
                                .orderButtons[index]]!,
                            style: ShadTheme.of(context).textTheme.h1Large,
                          ),

                          onPressed: () {
                            if (Operations.orderButtons[index] ==
                                ButtonType.equals) {
                              ref
                                  .read(calculatorProvider.notifier)
                                  .evaluateInput();
                            } else {
                              ref
                                  .read(calculatorProvider.notifier)
                                  .appendInput(Operations.orderButtons[index]);
                            }
                          },
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
