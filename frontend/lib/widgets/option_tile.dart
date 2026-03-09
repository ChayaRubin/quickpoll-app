import 'package:flutter/material.dart';
import '../core/constants.dart';
import '../models/option.dart';

class OptionTile extends StatelessWidget {
  const OptionTile({
    super.key,
    required this.option,
    this.selected = false,
    this.showVoteCount = true,
    this.onVote,
  });

  final Option option;
  final bool selected;
  final bool showVoteCount;
  final VoidCallback? onVote;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      shadowColor: Colors.black12,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(kCardRadius),
        side: BorderSide(
          color: selected ? AppColors.primary : Colors.transparent,
          width: 2,
        ),
      ),
      color: selected ? AppColors.primary.withValues(alpha: 0.08) : AppColors.card,
      child: InkWell(
        onTap: onVote,
        borderRadius: BorderRadius.circular(kCardRadius),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: kSpacingS, vertical: kSpacingS),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  option.text,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                    color: AppColors.text,
                  ),
                ),
              ),
              if (showVoteCount)
                Text(
                  '${option.votesCount}',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                    fontWeight: FontWeight.w500,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
