import 'package:elios_app/presentation/view/devicemanagement/components/generator_log.dart';
import 'package:elios_app/presentation/view/devicemanagement/components/generator_status_chip.dart';
import 'package:elios_app/presentation/view/devicemanagement/components/generator_table_header.dart';
import 'package:flutter/material.dart';

class LogsTable extends StatelessWidget {
  final List<GeneratorLog> logs;

  const LogsTable({super.key, required this.logs});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade200),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          children: [
            TableHeader(),
            ...logs.asMap().entries.map((entry) {
              int index = entry.key;
              GeneratorLog log = entry.value;
              return TableRow(log: log, isEven: index % 2 == 0);
            }).toList(),
          ],
        ),
      ),
    );
  }
}
// table row class
class TableRow extends StatelessWidget {
  final GeneratorLog log;
  final bool isEven;

  const TableRow({super.key, required this.log, required this.isEven});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: isEven ? Colors.grey.shade50 : Colors.white,
        border: Border(
          bottom: BorderSide(color: Colors.grey.shade200, width: 0.5),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              log.timestamp,
              style: const TextStyle(fontSize: 14),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              log.sn,
              style: const TextStyle(fontSize: 14),
            ),
          ),
          Expanded(
            flex: 1,
            child: GeneratorStatusChip(status: log.status),
          ),
          Expanded(
            flex: 2,
            child: Text(
              log.alarmCategory,
              style: const TextStyle(fontSize: 14),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              log.details,
              style: const TextStyle(fontSize: 14),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
