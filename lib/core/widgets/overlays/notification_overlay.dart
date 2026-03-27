import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/utils/extension.dart';
import 'package:elios_app/core/widgets/app_indicator.dart';
import 'package:elios_app/core/widgets/media_widgets/show_image_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/styles/theme/app_color.dart';
import '../../../presentation/logic/notifications/notification_cubit.dart';
import '../../../presentation/logic/notifications/notification_state.dart';
import '../../../presentation/logic/home/side_panel/side_panel_cubit.dart';

class NotificationOverlay extends StatefulWidget {
  final OverlayEntry overlayEntry;
  final SidePanelCubit sidePanelCubit;

  const NotificationOverlay({
    super.key,
    required this.overlayEntry,
    required this.sidePanelCubit,
  });

  @override
  State<NotificationOverlay> createState() => _NotificationOverlayState();
}

class _NotificationOverlayState extends State<NotificationOverlay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _anim;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _anim = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 300));
    _scale = CurvedAnimation(parent: _anim, curve: Curves.easeOut);
    _anim.forward();
  }

  @override
  void dispose() {
    _anim.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _anim.reverse().then((_) => widget.overlayEntry.remove()),
      child: Material(
        color: Colors.transparent,
        child: SafeArea(
          child: Align(
            alignment: Alignment.topRight,
            child: ScaleTransition(
              scale: _scale,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(0, 70, 140, 0),
                child: Container(
                  width: context.width * 0.4,
                  height: context.height * 0.35,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                          color: Colors.grey.withOpacity(0.1),
                          blurRadius: 4,
                          offset: const Offset(0, 1)),
                    ],
                  ),
                  child: _buildContent(),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContent() {
    return BlocProvider(
      create: (context) => NotificationCubit(),
      child: BlocBuilder<NotificationCubit, NotificationState>(
        builder: (context, state) {
          final notifications = state.notificationsPaginate.getCachedData();

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    Text(StringKeys.notifications,
                        style: TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                            fontSize: 20)),
                    const Spacer(),
                    IconButton(
                      icon: const Icon(Icons.close, color: AppColors.black),
                      onPressed: () => _anim
                          .reverse()
                          .then((_) => widget.overlayEntry.remove()),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1, color: Color(0xffD9D9D9)),

              // List
              Expanded(
                child: state.isLoading
                    ? const Center(child: AppIndicator())
                    : state.errorMessage != null
                        ? Center(
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 16),
                              child: Text(
                                state.errorMessage!,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Color(0xffA4A4A4),
                                ),
                              ),
                            ),
                          )
                        : notifications.isEmpty
                            ? const Center(
                                child: Text(
                                  'No notifications found',
                                  style: TextStyle(
                                      fontSize: 14, color: Color(0xffA4A4A4)),
                                ),
                              )
                            : ListView.separated(
                                controller: context
                                    .read<NotificationCubit>()
                                    .scrollController,
                                padding:
                                    const EdgeInsets.symmetric(vertical: 8),
                                itemCount: notifications.length +
                                    (state.isPaginationLoading ? 1 : 0),
                                separatorBuilder: (_, __) => const Divider(
                                    height: 1, color: Color(0xffD9D9D9)),
                                itemBuilder: (context, index) {
                                  if (index >= notifications.length) {
                                    return const Padding(
                                      padding: EdgeInsets.all(16),
                                      child: Center(
                                          child: CircularProgressIndicator(
                                              strokeWidth: 2)),
                                    );
                                  }

                                  final item = notifications[index];
                                  return ListTile(
                                    leading: CustomCircularImage(
                                      isBorder: true,
                                      path: item.imageUrl,
                                    ),
                                    title: Text(
                                      item.title ?? '',
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 14,
                                          color: Color(0xff4A4A68)),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    subtitle: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          item.message ?? '',
                                          style: const TextStyle(
                                              fontSize: 13,
                                              color: Color(0xffA4A4A4)),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        Text(
                                          _formatDate(
                                              item.createdAt ?? DateTime.now()),
                                          style: const TextStyle(
                                              fontSize: 12,
                                              color: Color(0xffA4A4A4)),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
              ),
            ],
          );
        },
      ),
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final diff = now.difference(date);
    if (diff.inDays > 0) return '${diff.inDays}d ago';
    if (diff.inHours > 0) return '${diff.inHours}h ago';
    if (diff.inMinutes > 0) return '${diff.inMinutes}m ago';
    return 'Just now';
  }
}
