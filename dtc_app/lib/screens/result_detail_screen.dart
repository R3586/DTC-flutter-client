import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/results_provider.dart';
import '../models/result_model.dart';

class ResultDetailScreen extends StatefulWidget {
  final String resultId;
  const ResultDetailScreen({super.key, required this.resultId});

  @override
  State<ResultDetailScreen> createState() => _ResultDetailScreenState();
}

class _ResultDetailScreenState extends State<ResultDetailScreen> {
  ResultModel? result;
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  _load() async {
    final prov = Provider.of<ResultsProvider>(context, listen: false);
    final r = await prov.getResult(widget.resultId);
    setState(() {
      result = r;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return Scaffold(
        appBar: AppBar(),
        body: Center(child: CircularProgressIndicator()),
      );
    }
    if (result == null) {
      return Scaffold(
        appBar: AppBar(),
        body: Center(child: Text('No se encontró el resultado')),
      );
    }
    return Scaffold(
      appBar: AppBar(title: Text('Detalle')),
      body: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          children: [
            Image.network(result!.imageUrl, height: 250),
            SizedBox(height: 12),
            Text(
              'Tumor type: ${result!.tumorType}',
              style: TextStyle(fontSize: 18),
            ),
            Text(
              'Confidence: ${(result!.confidence * 100).toStringAsFixed(2)}%',
            ),
            Text('Fecha: ${result!.createdAt.toLocal().toString()}'),
          ],
        ),
      ),
    );
  }
}
