import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/models/gold_model.dart';
import '../../data/repo/gold_repo.dart';
import 'gold_state.dart';

class GoldCubit extends Cubit<GoldState> {
  GoldCubit(this.goldRepo) : super(GoldInitial());

  final GoldRepo goldRepo;

  Future<void> getGoldPrice() async {
    emit(GoldLoading());

    try {
      GoldModel gold = await goldRepo.getGoldPrice();

      emit(GoldSuccess(gold));
    } catch (e) {
      emit(GoldError(e.toString()));
    }
  }
}