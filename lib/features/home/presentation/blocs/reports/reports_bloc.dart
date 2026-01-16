import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/data_sources/reports_data_source.dart';
import '../../../data/models/report_model.dart';

part 'reports_event.dart';
part 'reports_state.dart';

class ReportsBloc extends Bloc<ReportsEvent, ReportsState> {
  final ReportsDataSource _reportsDataSource;

  ReportsBloc(this._reportsDataSource) : super(ReportsInitial()) {
    on<FetchAllReports>(_onFetchAllReports);
  }

  Future<void> _onFetchAllReports(
    FetchAllReports event,
    Emitter<ReportsState> emit,
  ) async {
    emit(ReportsLoading());
    final result = await _reportsDataSource.getAllReports();
    result.fold(
      (failure) => emit(ReportsError(failure.message)),
      (report) => emit(ReportsLoaded(report)),
    );
  }
}
