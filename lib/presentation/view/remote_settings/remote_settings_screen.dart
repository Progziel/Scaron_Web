import 'package:elios_app/core/styles/app_styles.dart';
import 'package:elios_app/core/utils/spaces_util.dart';
import 'package:elios_app/core/utils/utils.dart';
import 'package:elios_app/core/widgets/app_indicator.dart';
import 'package:elios_app/core/widgets/elios_responsiveness.dart';
import 'package:elios_app/presentation/logic/remote_settings/remote_settings_cubit.dart';
import 'package:elios_app/presentation/logic/remote_settings/remote_settings_state.dart';
import 'package:elios_app/presentation/view/remote_settings/components/remote_settings_tabs.dart';
import 'package:elios_app/presentation/view/remote_settings/components/remote_settings_section_content.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RemoteSettingsScreen extends StatelessWidget {
  final String serialNumber;
  final String memberId;

  const RemoteSettingsScreen({
    super.key,
    required this.serialNumber,
    required this.memberId,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => RemoteSettingsCubit()
        ..fetchRemoteSettingsValues(
          serialNumber: serialNumber,
          memberId: memberId,
        ),
      child: Builder(
        builder: (context) {
          return Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              automaticallyImplyLeading: false,
              title: Text(
                'Remote Settings - SN: $serialNumber',
                style: AppStyles.body(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              backgroundColor: Colors.white,
              elevation: 0,
              actions: [
                IconButton(
                  icon: const Icon(Icons.refresh, color: Colors.black),
                  tooltip: 'Refresh',
                  onPressed: () {
                    context
                        .read<RemoteSettingsCubit>()
                        .fetchRemoteSettingsValues(
                          serialNumber: serialNumber,
                          memberId: memberId,
                        );
                  },
                ),
              ],
            ),
            body: BlocConsumer<RemoteSettingsCubit, RemoteSettingsState>(
              listener: (context, state) {
                if (state.successMessage != null) {
                  showCustomSnackbar(
                      context: context,
                      message: state.successMessage ?? '',
                      type: SnackbarType.success);
                }
                if (state.errorMessage != null) {
                  showCustomSnackbar(
                      context: context,
                      message: state.errorMessage ?? '',
                      type: SnackbarType.error);
                }
              },
              builder: (context, state) {
                if (state.isLoadingValues && !state.hasData) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        AppIndicator(),
                        SpaceH10(),
                        Text('Loading remote settings...',
                            style: AppStyles.body()),
                      ],
                    ),
                  );
                }

                if (!state.hasData) {
                  return Center(
                    child: Container(
                      padding: const EdgeInsets.all(32),
                      margin: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 10,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.error_outline,
                              size: 64, color: Colors.orange),
                          const SizedBox(height: 16),
                          const Text(
                            'No data available',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: Color(0xff4A4A68),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Unable to load remote settings',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[600],
                            ),
                          ),
                          const SizedBox(height: 24),
                          ElevatedButton.icon(
                            onPressed: () {
                              context.read<RemoteSettingsCubit>().refresh();
                            },
                            icon: const Icon(Icons.refresh),
                            label: const Text('Retry'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.orange,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 24,
                                vertical: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                return EliosResponsiveness(
                  mobile: _buildMobileLayout(context, state),
                  desktop: _buildDesktopLayout(context, state),
                );
              },
            ),
          );
        },
      ),
    );
  }

  Widget _buildMobileLayout(BuildContext context, RemoteSettingsState state) {
    return Container(
      color: Colors.white,
      child: Column(
        children: [
          Container(
            color: Colors.white,
            child: RemoteSettingsTabs(
              sections: state.availableSections,
              selectedSection: state.selectedSection,
              onSectionSelected: (section) {
                context.read<RemoteSettingsCubit>().selectSection(section);
              },
            ),
          ),
          Expanded(
            child: RemoteSettingsSectionContent(
              sectionName: state.selectedSection,
              fields: state.currentValues
                      ?.getFieldsForSection(state.selectedSection) ??
                  [],
              isLoadingRead: state.isLoadingValues,
              isLoadingSet: state.isUpdating,
              onRead: () {
                final currentFields = state.currentValues
                        ?.getFieldsForSection(state.selectedSection) ??
                    [];
                final registerStrs = currentFields
                    .map((f) => f.register)
                    .where((r) => r.isNotEmpty)
                    .join(',');
                context.read<RemoteSettingsCubit>().fetchRemoteSettingsValues(
                      serialNumber: serialNumber,
                      memberId: memberId,
                      registers: registerStrs.isNotEmpty ? registerStrs : null,
                    );
              },
              onUpdate: (registers) {
                context.read<RemoteSettingsCubit>().updateRemoteSettings(
                      serialNumber: serialNumber,
                      memberId: memberId,
                      registers: registers,
                    );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopLayout(BuildContext context, RemoteSettingsState state) {
    return Container(
      color: Colors.white,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 250,
            color: Colors.white,
            child: RemoteSettingsTabs(
              sections: state.availableSections,
              selectedSection: state.selectedSection,
              onSectionSelected: (section) {
                context.read<RemoteSettingsCubit>().selectSection(section);
              },
              isVertical: true,
            ),
          ),
          Expanded(
            child: RemoteSettingsSectionContent(
              sectionName: state.selectedSection,
              fields: state.currentValues
                      ?.getFieldsForSection(state.selectedSection) ??
                  [],
              isLoadingRead: state.isLoadingValues,
              isLoadingSet: state.isUpdating,
              onRead: () {
                final currentFields = state.currentValues
                        ?.getFieldsForSection(state.selectedSection) ??
                    [];
                final registerStrs = currentFields
                    .map((f) => f.register)
                    .where((r) => r.isNotEmpty)
                    .join(',');
                context.read<RemoteSettingsCubit>().fetchRemoteSettingsValues(
                      serialNumber: serialNumber,
                      memberId: memberId,
                      registers: registerStrs.isNotEmpty ? registerStrs : null,
                    );
              },
              onUpdate: (registers) {
                context.read<RemoteSettingsCubit>().updateRemoteSettings(
                      serialNumber: serialNumber,
                      memberId: memberId,
                      registers: registers,
                    );
              },
            ),
          ),
        ],
      ),
    );
  }
}
