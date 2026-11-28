import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lab B - DataTable Sorting',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      home: const CarTablePage(),
    );
  }
}

class Car {
  final String make;
  final String model;
  final int price;

  const Car({required this.make, required this.model, required this.price});
}

class CarTablePage extends StatefulWidget {
  const CarTablePage({super.key});

  @override
  State<CarTablePage> createState() => _CarTablePageState();
}

class _CarTablePageState extends State<CarTablePage> {
  final List<Car> _cars = [
    const Car(make: 'Proton', model: 'Saga', price: 34990),
    const Car(make: 'Toyota', model: 'Vios', price: 88000),
    const Car(make: 'Perodua', model: 'Myvi', price: 51000),
    const Car(make: 'Honda', model: 'City', price: 85000),
    const Car(make: 'Proton', model: 'X50', price: 94000),
    const Car(make: 'Perodua', model: 'Bezza', price: 38000),
    const Car(make: 'Honda', model: 'Civic', price: 140000),
    const Car(make: 'Toyota', model: 'Camry', price: 210000),
  ];

  // null = no column sorted yet (the "default" screenshot, no arrow).
  int? _sortColumnIndex;
  bool _sortAscending = true;

  void _sort(
    Comparable Function(Car car) getField,
    int columnIndex,
    bool ascending,
  ) {
    setState(() {
      _cars.sort((a, b) {
        final result = getField(a).compareTo(getField(b));
        return ascending ? result : -result;
      });
      _sortColumnIndex = columnIndex;
      _sortAscending = ascending;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Car Price Values')),
      body: SingleChildScrollView(
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: DataTable(
            sortColumnIndex: _sortColumnIndex,
            sortAscending: _sortAscending,
            columns: [
              DataColumn(
                label: const Text('Car Make'),
                onSort: (index, ascending) =>
                    _sort((c) => c.make, index, ascending),
              ),
              DataColumn(
                label: const Text('Model'),
                onSort: (index, ascending) =>
                    _sort((c) => c.model, index, ascending),
              ),
              DataColumn(
                label: const Text('Price (RM)'),
                numeric: true,
                onSort: (index, ascending) =>
                    _sort((c) => c.price, index, ascending),
              ),
            ],
            rows: _cars
                .map(
                  (car) => DataRow(
                    cells: [
                      DataCell(Text(car.make)),
                      DataCell(Text(car.model)),
                      DataCell(Text(car.price.toString())),
                    ],
                  ),
                )
                .toList(),
          ),
        ),
      ),
    );
  }
}
