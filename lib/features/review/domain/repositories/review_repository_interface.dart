
import 'package:get/get_connect/http/src/response/response.dart';
import 'package:wide_delivery/interface/repository_interface.dart';

abstract class ReviewRepositoryInterface implements RepositoryInterface{
  Future<Response> getReviewList(int offset, int isSaved);

  Future<Response> saveReview( int? reviewId, int isSaved);
}