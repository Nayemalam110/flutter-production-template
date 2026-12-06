import 'package:flutter_test/flutter_test.dart';
import 'package:template_flutter/features/product/model/product_model.dart';

void main() {
  group('ProductsResponse', () {
    test('parses products and pagination metadata from JSON', () {
      final json = <String, dynamic>{
        'success': true,
        'message': 'Loaded',
        'data': {
          'products': [
            {
              'id': 101,
              'name': 'Organic Coffee',
              'price': '12.50',
              'regular_price': '15.00',
              'sale_price': '12.50',
              'on_sale': true,
              'image': 'https://example.com/coffee.jpg',
              'rating': '4.8',
              'review_count': 42,
              'stock_status': 'instock',
              'in_stock': true,
            },
          ],
          'pagination': {
            'current_page': 1,
            'per_page': 10,
            'total_products': 25,
            'total_pages': 3,
            'has_next': true,
            'has_prev': false,
          },
        },
      };

      final response = ProductsResponse.fromJson(json);

      expect(response.success, isTrue);
      expect(response.data?.products?.length, equals(1));
      expect(response.data?.products?.first.name, equals('Organic Coffee'));
      expect(response.data?.products?.first.onSale, isTrue);
      expect(response.data?.pagination?.hasNext, isTrue);
      expect(response.data?.pagination?.totalPages, equals(3));

      final serialized = response.toJson();
      expect(serialized['success'], isTrue);
    });
  });
}
