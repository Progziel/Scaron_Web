import 'package:elios_app/presentation/view/devicemanagement/components/generator_header_section.dart';
import 'package:elios_app/presentation/view/devicemanagement/components/generator_log.dart';
import 'package:elios_app/presentation/view/devicemanagement/components/generator_logs_table.dart';
import 'package:flutter/material.dart';

class GeneratorLogsTab extends StatefulWidget {
  const GeneratorLogsTab({super.key});

  @override
  State<GeneratorLogsTab> createState() => _GeneratorLogsTabState();
}

class _GeneratorLogsTabState extends State<GeneratorLogsTab> {
  final TextEditingController _searchController = TextEditingController();
  List<GeneratorLog> logs = [
    GeneratorLog(
      timestamp: 'Today, 10:42 AM',
      sn: '20562074242001',
      status: LogStatus.on,
      alarmCategory: 'No Load Detected',
      details: 'Generator start signal sent successfully.',
    ),
    GeneratorLog(
      timestamp: 'Today, 09:20 AM',
      sn: '20562074242001',
      status: LogStatus.on,
      alarmCategory: '',
      details: 'No power detected at GEN port after 1 min of dry contact ON.',
    ),
    GeneratorLog(
      timestamp: 'Today, 11:30 AM',
      sn: '20562074242001',
      status: LogStatus.starting,
      alarmCategory: 'Undervoltage',
      details: 'System offline start after 10 minutes dry contact opened & closed again.',
    ),
    GeneratorLog(
      timestamp: 'Today, 10:30 AM',
      sn: 'GEN2025270701X',
      status: LogStatus.on,
      alarmCategory: 'Overfrequency',
      details: 'Generator successfully detected on GEN port after retry.',
    ),
    GeneratorLog(
      timestamp: 'Today, 11:25 AM',
      sn: 'GEN2025270701X',
      status: LogStatus.off,
      alarmCategory: 'Over Voltage',
      details: 'GEN Port voltage exceeded threshold.',
    ),
    GeneratorLog(
      timestamp: 'Today, 12:05 PM',
      sn: '20562074242001',
      status: LogStatus.off,
      alarmCategory: 'Dry Contact Terminal',
      details: 'Over Voltage cleared at GEN Port.',
    ),
    GeneratorLog(
      timestamp: 'Today, 04:10 AM',
      sn: '20562074242001',
      status: LogStatus.off,
      alarmCategory: '',
      details: 'Generator turned off remotely.',
    ),
    GeneratorLog(
      timestamp: 'Today, 08:05 AM',
      sn: '20562074242001',
      status: LogStatus.off,
      alarmCategory: '',
      details: 'GEN port no longer receiving power (Status: OFFLINE).',
    ),
  ];

  List<GeneratorLog> filteredLogs = [];

  @override
  void initState() {
    super.initState();
    filteredLogs = logs;
    _searchController.addListener(_filterLogs);
  }

  void _filterLogs() {
    setState(() {
      if (_searchController.text.isEmpty) {
        filteredLogs = logs;
      } else {
        filteredLogs = logs
            .where((log) =>
                log.details
                    .toLowerCase()
                    .contains(_searchController.text.toLowerCase()) ||
                log.sn
                    .toLowerCase()
                    .contains(_searchController.text.toLowerCase()) ||
                log.alarmCategory
                    .toLowerCase()
                    .contains(_searchController.text.toLowerCase()))
            .toList();
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GeneratorHeaderSection(
          searchController: _searchController,
          onFilterPressed: () {},
        ),
        Expanded(child: LogsTable(logs: filteredLogs)),
      ],
    );
  }
}


