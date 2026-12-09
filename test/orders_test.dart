import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:san_aa/core/failure/failure.dart';
import 'package:san_aa/features/booking/domain/entity/booking_entity.dart';
import 'package:san_aa/features/orders/domain/repo/orders_repository.dart';
import 'package:san_aa/features/orders/presentation/view_model/orders_cubit.dart';
import 'package:san_aa/features/orders/presentation/view_model/orders_state.dart';

class _FakeOrdersRepository implements OrdersRepository {
  bool shouldFail = false;

  @override
  Future<Either<Failure, List<BookingEntity>>> getBookings() async {
    if (shouldFail) {
      return const Left(Failure('Server error'));
    }
    return const Right([
      BookingEntity(
        id: '1',
        workerId: 2,
        workerName: 'محمد علي',
        workerJob: 'كهربائي',
        workerAvatar: '',
        categoryId: 2,
        serviceName: 'خدمة الكهرباء',
        date: '2026-12-16',
        time: '09:00 ص',
        price: 250,
        status: 'pending',
        createdAt: '2026-12-09T10:15:00',
        updatedAt: '2026-12-09T10:15:00',
      ),
      BookingEntity(
        id: '2',
        workerId: 1,
        workerName: 'أحمد محمد',
        workerJob: 'سباك',
        workerAvatar: '',
        categoryId: 1,
        serviceName: 'خدمة السباكة',
        date: '2026-11-25',
        time: '11:00 ص',
        price: 200,
        status: 'completed',
        createdAt: '2026-11-20T09:30:00',
        updatedAt: '2026-11-25T13:00:00',
      ),
      BookingEntity(
        id: '3',
        workerId: 5,
        workerName: 'يوسف أحمد',
        workerJob: 'نقاش',
        workerAvatar: '',
        categoryId: 3,
        serviceName: 'خدمة النقاشة',
        date: '2026-11-18',
        time: '03:00 م',
        price: 350,
        status: 'cancelled',
        createdAt: '2026-11-15T17:45:00',
        updatedAt: '2026-11-16T08:20:00',
      ),
    ]);
  }
}

void main() {
  test(
    'OrdersCubit splits current and previous bookings and switches tabs',
    () async {
      final cubit = OrdersCubit(_FakeOrdersRepository());
      await cubit.loadOrders();

      expect(cubit.state, isA<OrdersLoaded>());
      var loaded = cubit.state as OrdersLoaded;
      expect(loaded.currentOrders.length, 1);
      expect(loaded.previousOrders.length, 2);
      expect(loaded.selectedTab, 0);

      cubit.selectTab(1);
      loaded = cubit.state as OrdersLoaded;
      expect(loaded.selectedTab, 1);

      await cubit.close();
    },
  );

  test('OrdersCubit emits OrdersError on failure', () async {
    final repo = _FakeOrdersRepository()..shouldFail = true;
    final cubit = OrdersCubit(repo);
    await cubit.loadOrders();

    expect(cubit.state, isA<OrdersError>());
    await cubit.close();
  });
}
