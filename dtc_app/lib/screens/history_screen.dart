import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/results_provider.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  @override
  void initState() {
    super.initState();
    final prov = Provider.of<ResultsProvider>(context, listen: false);
    prov.fetchResults();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Historial')),
      body: Consumer<ResultsProvider>(
        builder: (context, prov, _) {
          if (prov.loading) return Center(child: CircularProgressIndicator());
          if (prov.results.isEmpty) {
            return Center(child: Text('Sin resultados'));
          }
          return ListView.builder(
            itemCount: prov.results.length,
            itemBuilder: (_, i) {
              final r = prov.results[i];
              return Card(
                elevation: 3,
                shadowColor: Color(0xFF7B4BFF).withValues(alpha: 0.2),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: ListTile(
                  contentPadding: EdgeInsets.all(12),
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      r.imageUrl,
                      width: 70,
                      height: 70,
                      fit: BoxFit.cover,
                    ),
                  ),
                  title: Text(
                    r.tumorType,
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    'Confianza: ${(r.confidence * 100).toStringAsFixed(2)}%',
                  ),
                  trailing: Icon(Icons.chevron_right),
                  onTap: () =>
                      Navigator.pushNamed(context, '/result', arguments: r.id),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
