import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_ieee/core/network/result.dart';
import 'package:news_ieee/features/home/data/api/home_api.dart';
import 'package:news_ieee/features/home/data/model/news_model.dart';
import 'package:news_ieee/features/home/view_model/home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(InitState());
  List<Articles> listOfNews = [];
  String error = " ";
  Future<void> getNews() async {
    emit(LoadState());
    final result = await HomeApi.evreyThing();
    switch (result) {
      case ApiSuccess<ApiModel>():
        listOfNews = result.data.articles ?? [];
        emit(SuccessState());
      case ApiError<ApiModel>():
        error = result.failure;
        emit(ErrorState());
    }
  }
}
