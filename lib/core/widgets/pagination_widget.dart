import 'package:flutter/material.dart';

class PaginationWidget extends StatelessWidget {
  final int currentPage;
  final int totalPages;
  final int totalCount;
  final int pageSize;
  final VoidCallback? onPrevious;
  final VoidCallback? onNext;
  final Function(int)? onPageTap;

  const PaginationWidget({
    super.key,
    required this.currentPage,
    required this.totalPages,
    required this.totalCount,
    this.pageSize = 10,
    this.onPrevious,
    this.onNext,
    this.onPageTap,
  });

  int get startEntry {
    if (totalCount == 0) return 0;
    return ((currentPage - 1) * pageSize) + 1;
  }

  int get endEntry {
    if (totalCount == 0) return 0;
    final end = currentPage * pageSize;
    return end > totalCount ? totalCount : end;
  }

  @override
  Widget build(BuildContext context) {
    final canGoPrevious = currentPage > 1;
    final canGoNext = currentPage < totalPages;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Showing $startEntry to $endEntry of $totalCount entries',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[600],
            ),
          ),
          Row(
            children: [
              // Previous button
              Material(
                color: canGoPrevious ? Colors.grey[200] : Colors.grey[100],
                borderRadius: BorderRadius.circular(8),
                child: InkWell(
                  onTap: canGoPrevious ? onPrevious : null,
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    width: 36,
                    height: 36,
                    alignment: Alignment.center,
                    child: Icon(
                      Icons.arrow_back_ios,
                      size: 16,
                      color: canGoPrevious ? Colors.grey[700] : Colors.grey[400],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              // Current page button
              Material(
                color: Colors.orange,
                borderRadius: BorderRadius.circular(8),
                child: InkWell(
                  onTap: onPageTap != null ? () => onPageTap!(currentPage) : null,
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    width: 36,
                    height: 36,
                    alignment: Alignment.center,
                    child: Text(
                      '$currentPage',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              // Next button
              Material(
                color: canGoNext ? Colors.grey[200] : Colors.grey[100],
                borderRadius: BorderRadius.circular(8),
                child: InkWell(
                  onTap: canGoNext ? onNext : null,
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    width: 36,
                    height: 36,
                    alignment: Alignment.center,
                    child: Icon(
                      Icons.arrow_forward_ios,
                      size: 16,
                      color: canGoNext ? Colors.grey[700] : Colors.grey[400],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

