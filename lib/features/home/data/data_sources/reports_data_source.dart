import '../../../../core/http/either.dart';
import '../../../../core/http/failure.dart';
import '../../../../core/http/http.dart';
import '../../../../core/helpers/helpers.dart';
import '../models/report_model.dart';

abstract interface class ReportsDataSource {
  Future<Either<Failure, ReportModel>> getAllReports();
}

class ReportsDataSourceImpl implements ReportsDataSource {
  final GenericDataSource _genericDataSource;

  ReportsDataSourceImpl(this._genericDataSource);

  @override
  Future<Either<Failure, ReportModel>> getAllReports() async {
    return await _genericDataSource.fetchResult<ReportModel>(
      endpoint: Endpoints.reports,
      fromJson: ReportModel.fromJson,
    );
  }
}
