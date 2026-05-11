import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class CardInputFormatters {
  CardInputFormatters._();

  /// Formatter for card number: #### #### #### ####
  static final cardNumber = MaskTextInputFormatter(
    mask: '#### #### #### ####',
    filter: {"#": RegExp(r'[0-9]')},
    type: MaskAutoCompletionType.lazy,
  );

  /// Formatter for expiry date: ##/## (MM/YY)
  static final cardExpiry = MaskTextInputFormatter(
    mask: '##/##',
    filter: {"#": RegExp(r'[0-9]')},
    type: MaskAutoCompletionType.lazy,
  );

  /// Formatter for CVC: ###
  static final cardCvc = MaskTextInputFormatter(
    mask: '###',
    filter: {"#": RegExp(r'[0-9]')},
    type: MaskAutoCompletionType.lazy,
  );
}
