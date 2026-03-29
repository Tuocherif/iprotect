import 'package:flutter/cupertino.dart';
import 'package:iprotect/common_widgets/custom_raised_button.dart';


class SocialSignInButton extends CustomRaisedButton {
  SocialSignInButton(
      {required String assetName,
      required String text,
       required Color color,
       required Color textColor,
       required final void Function()? onPressed})
      : assert (text!= null),
        assert  (assetName!=null),
        super(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Image.asset(assetName),
                Text(
                  text,
                  style: TextStyle(color: textColor, fontSize: 15),
                ),
                Opacity(
                  opacity: 0.0,
                  child: Image.asset(assetName),
                ),
              ],
            ),
            color: color,
            onPressed: onPressed!,
      width: 80);
}
