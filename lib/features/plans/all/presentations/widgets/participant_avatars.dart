import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../models/participant_model.dart';
class ParticipantAvatars extends StatelessWidget {
  final List<Participant> participants;
  final int extraCount;

  const ParticipantAvatars({
    Key? key,
    required this.participants,
    this.extraCount = 0,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 35,
      child: Stack(
        children: [
          for (int i = 0; i < participants.length; i++)
            Positioned(
              left: i * 20,
              child: CircleAvatar(
                radius: 14,
                backgroundImage: NetworkImage(participants[i].imageUrl),
              ),
            ),
          if (extraCount > 0)
            Positioned(
              left: participants.length *20,
              child: CircleAvatar(
                radius: 14,
                backgroundColor: Color(0xFF25A8A9),
                child: Text(
                  "+$extraCount",
                  style: TextStyle(color: Colors.white, fontSize: 10.sp),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

