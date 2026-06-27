import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/transaction_model.dart';

class TransactionCard
    extends StatelessWidget {

  final TransactionModel transaction;

  const TransactionCard({
    super.key,
    required this.transaction,
  });

  @override
  Widget build(BuildContext context) {

    return Card(

      child: ListTile(

        leading: const Icon(
          Icons.swap_horiz,
        ),

        title: Text(
          transaction.receiverEmail,
        ),

        subtitle: Text(
          DateFormat(
            "dd/MM/yyyy HH:mm",
          ).format(
            transaction.createdAt,
          ),
        ),

        trailing: Text(
          "${transaction.amount} FCFA",
        ),
      ),
    );
  }
}