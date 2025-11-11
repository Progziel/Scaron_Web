import 'package:flutter/material.dart';
import '../styles/theme/app_color.dart';

class PaginationWidget extends StatelessWidget {
  final int currentPage;
  final int totalPages;
  final int totalItems;
  final int itemsPerPage;
  final Function(int) onPageChanged;

  const PaginationWidget({
    super.key,
    required this.currentPage,
    required this.totalPages,
    required this.totalItems,
    required this.itemsPerPage,
    required this.onPageChanged,
  });

  @override
  Widget build(BuildContext context) {
    // Show pagination if there are items
    if (totalItems <= 0) return const SizedBox.shrink();
    
    // Ensure totalPages is at least 1 if there are items
    final effectiveTotalPages = totalPages > 0 ? totalPages : 1;

    final startItem = ((currentPage - 1) * itemsPerPage) + 1;
    final endItem = (currentPage * itemsPerPage) > totalItems 
        ? totalItems 
        : (currentPage * itemsPerPage);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(color: Colors.grey.withOpacity(0.2)),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Showing $startItem to $endItem of $totalItems entries',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[600],
            ),
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Previous button
              _PaginationButton(
                icon: Icons.chevron_left,
                onTap: currentPage > 1 
                    ? () => onPageChanged(currentPage - 1)
                    : null,
              ),
              const SizedBox(width: 8),
              // Page numbers - show only current page for simple design
              if (effectiveTotalPages <= 5)
                ...List.generate(effectiveTotalPages, (index) {
                  final page = index + 1;
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2),
                    child: _PageNumberButton(
                      page: page,
                      isActive: currentPage == page,
                      onTap: () {
                        if (page != currentPage) {
                          onPageChanged(page);
                        }
                      },
                    ),
                  );
                })
              else
                ..._buildPageNumbers(effectiveTotalPages),
              const SizedBox(width: 8),
              // Next button
              _PaginationButton(
                icon: Icons.chevron_right,
                onTap: currentPage < effectiveTotalPages 
                    ? () => onPageChanged(currentPage + 1)
                    : null,
              ),
            ],
          ),
        ],
      ),
    );
  }

  List<Widget> _buildPageNumbers(int totalPages) {
    List<Widget> pages = [];
    int maxVisible = 5;
    
    int startPage = (currentPage - (maxVisible ~/ 2)).clamp(1, totalPages - maxVisible + 1);
    int endPage = (startPage + maxVisible - 1).clamp(1, totalPages);

    // Show first page if not visible
    if (startPage > 1) {
      pages.add(_PageNumberButton(
        page: 1,
        isActive: currentPage == 1,
        onTap: () {
          if (currentPage != 1) {
            onPageChanged(1);
          }
        },
      ));
      if (startPage > 2) {
        pages.add(Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Text('...', style: TextStyle(color: Colors.grey[600], fontSize: 14)),
        ));
      }
    }

    // Show visible page numbers
    for (int i = startPage; i <= endPage; i++) {
      pages.add(Padding(
        padding: const EdgeInsets.symmetric(horizontal: 2),
        child: _PageNumberButton(
          page: i,
          isActive: currentPage == i,
          onTap: () => onPageChanged(i),
        ),
      ));
    }

    // Show last page if not visible
    if (endPage < totalPages) {
      if (endPage < totalPages - 1) {
        pages.add(Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Text('...', style: TextStyle(color: Colors.grey[600], fontSize: 14)),
        ));
      }
      pages.add(Padding(
        padding: const EdgeInsets.symmetric(horizontal: 2),
        child: _PageNumberButton(
          page: totalPages,
          isActive: currentPage == totalPages,
          onTap: () {
            if (currentPage != totalPages) {
              onPageChanged(totalPages);
            }
          },
        ),
      ));
    }

    return pages;
  }
}

class _PaginationButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;

  const _PaginationButton({
    required this.icon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: onTap != null ? Colors.white : Colors.grey[200],
          border: Border.all(
            color: Colors.grey[300]!,
            width: 1,
          ),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Icon(
          icon,
          size: 18,
          color: onTap != null ? Colors.grey[700] : Colors.grey[400],
        ),
      ),
    );
  }
}

class _PageNumberButton extends StatelessWidget {
  final int page;
  final bool isActive;
  final VoidCallback onTap;

  const _PageNumberButton({
    required this.page,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: isActive ? AppColors.primary : Colors.white,
          border: Border.all(
            color: isActive ? AppColors.primary : Colors.grey[300]!,
            width: 1,
          ),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Center(
          child: Text(
            '$page',
            style: TextStyle(
              fontSize: 14,
              fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
              color: isActive ? Colors.white : Colors.black87,
            ),
          ),
        ),
      ),
    );
  }
}

