import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:recipe_finder/data/model/meal.dart';
import 'package:recipe_finder/data/model/category.dart';

class MealApi {
  final Dio dio = Dio(
    BaseOptions(
      baseUrl: 'https://meal-db-sandy.vercel.app',
      headers: {
        'X-DB-NAME': '9287cb38-28e3-4e6d-98ba-1fd43e984dc2',
      },
    ),
  );

  Future<List<dynamic>> getMeals() async {
    try {
      final res = await dio.get('/meals');
      return res.data;
    } on DioException catch (e) {
      print('DioError details: $e');
      rethrow;
    }
  }

  Future<List<dynamic>> getCategories() async {
    try {
      final res = await dio.get('/categories');
      return res.data;
    } on DioException catch (e) {
      print('DioError details: $e');
      rethrow;
    }
  }
}
