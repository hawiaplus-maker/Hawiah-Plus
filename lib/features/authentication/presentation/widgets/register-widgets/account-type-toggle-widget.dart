import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AccountTypeToggleWidget extends StatelessWidget {
  final int selectedAccountType;
  final List<String> accountTypes;
  final Function(int?) onToggle;

  const AccountTypeToggleWidget({
    super.key,
    required this.selectedAccountType,
    required this.accountTypes,
    required this.onToggle,
  });

  static const Color _activeBgColor = Color(0xff2204AE);
  static const Color _activeFgColor = Color(0xffFFFFFF);
  static const Color _inactiveBgColor = Color(0xffF5F6FF);
  static const Color _inactiveFgColor = Color(0xffA4A4A4);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 0.9.sw,
      height: 0.07.sh,
      decoration: BoxDecoration(
        color: _inactiveBgColor,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Row(
        children: List.generate(accountTypes.length, (index) {
          final isSelected = index == selectedAccountType;
          return Expanded(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => onToggle(index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeInOut,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isSelected ? _activeBgColor : Colors.transparent,
                  borderRadius: BorderRadius.circular(20.r),
                ),
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                child: Text(
                  accountTypes[index].tr(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w700,
                    color: isSelected ? _activeFgColor : _inactiveFgColor,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
