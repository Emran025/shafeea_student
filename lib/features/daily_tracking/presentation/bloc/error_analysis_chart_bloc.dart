import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:shafeea/features/daily_tracking/domain/usecases/get_error_analysis_chart_data.dart';
import 'package:shafeea/core/models/bar_chart_datas.dart';
import 'package:shafeea/features/home/domain/entities/chart_filter.dart';

part 'error_analysis_chart_event.dart';
part 'error_analysis_chart_state.dart';

class ErrorAnalysisChartBloc
    extends Bloc<ErrorAnalysisChartEvent, ErrorAnalysisChartState> {
  final GetErrorAnalysisChartData getErrorAnalysisChartData;

  ErrorAnalysisChartBloc({required this.getErrorAnalysisChartData})
    : super(ErrorAnalysisChartInitial()) {
    on<LoadErrorAnalysisChartData>(_onLoadErrorAnalysisChartData);
    on<UpdateErrorAnalysisChartFilter>(_onUpdateErrorAnalysisChartFilter);
  }

  Future<void> _onLoadErrorAnalysisChartData(
    LoadErrorAnalysisChartData event,
    Emitter<ErrorAnalysisChartState> emit,
  ) async {
    emit(ErrorAnalysisChartLoading());
    final result = await getErrorAnalysisChartData(
      GetErrorAnalysisChartDataParams(filter: event.filter),
    );
    result.fold(
      (failure) => emit(ErrorAnalysisChartError(message: failure.toString())),
      (chartData) => emit(
        ErrorAnalysisChartLoaded(chartData: chartData, filter: event.filter),
      ),
    );
  }

  Future<void> _onUpdateErrorAnalysisChartFilter(
    UpdateErrorAnalysisChartFilter event,
    Emitter<ErrorAnalysisChartState> emit,
  ) async {
    if (state is ErrorAnalysisChartLoaded) {
      add(LoadErrorAnalysisChartData(filter: event.filter));
    }
  }
}
