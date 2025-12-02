import 'package:flutter/material.dart';
import 'package:shopping_app/core/common/widget/product_item_widget.dart';
import 'package:shopping_app/feature/home/domain/entities/categories_entity.dart';
import 'package:shopping_app/feature/home/domain/entities/product_entity.dart';
import 'package:shopping_app/feature/home/domain/use_case/get_catogories_use_case.dart';
import 'package:shopping_app/feature/home/domain/use_case/get_product_use_case.dart';
import 'package:shopping_app/feature/home/presntation/view_model/home_cubit.dart';
import 'package:shopping_app/feature/home/presntation/widgets/tab_container_widget.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  static const String routeName = 'HomeScreen';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final HomeCubit cubit;
  @override
  void initState() {
    cubit = HomeCubit(
      intjectableGetCategoriesUseCase(),
      injectableGetProductUseCase(),
    );
    cubit.getCategoties();
    cubit.getProducts();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 16),
          Text.rich(
            TextSpan(
              text: 'Hi !,\n',
              style: TextStyle(
                color: Color(0xff212121),
                fontSize: 17,
                fontWeight: FontWeight.w600,
              ),
              children: [
                TextSpan(
                  text: 'Let’s start your shopping',
                  style: TextStyle(
                    color: Color(0xff212121),
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 16),
          Text(
            "Categories",
            style: TextStyle(
              color: Color(0xff212121),
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 5),
          //! getCategories
          BlocBuilder<HomeCubit, HomeState>(
            bloc: cubit,
            builder: (context, state) {
              if (state is ErrorHome) {
                return Center(
                  child: Text(
                    'error',
                    style: Theme.of(
                      context,
                    ).textTheme.displayLarge?.copyWith(color: Colors.red),
                  ),
                );
              }
              if (state is SuccessHome) {
                return SizedBox(
                  height: 100,
                  child: TabContainerWidget(categories: cubit.listOfCatogries),
                );
              }
              return Skeletonizer(
                enabled: true,
                child: TabContainerWidget(categories: dummyCategories),
              );
            },
          ),
          BlocBuilder<HomeCubit, HomeState>(
            bloc: cubit,
            builder: (context, state) {
              if (state is ErrorHome) {
                return Center(
                  child: Text(
                    'error',
                    style: Theme.of(
                      context,
                    ).textTheme.displayLarge?.copyWith(color: Colors.red),
                  ),
                );
              }
              if (state is SuccessHome) {
                return Expanded(
                  child: GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 163 / 320,
                      mainAxisSpacing: 18,
                      crossAxisSpacing: 30,
                    ),
                    itemCount: cubit.listOFProducts.length,
                    itemBuilder: (context, index) =>
                        ProductItemWidget(product: cubit.listOFProducts[index]),
                  ),
                );
              }
              return Expanded(
                child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 163 / 320,
                    mainAxisSpacing: 18,
                    crossAxisSpacing: 30,
                  ),
                  itemCount: cubit.listOFProducts.length,
                  itemBuilder: (context, index) => Skeletonizer(
                    enabled: true,
                    child: ProductItemWidget(product: dummyProducts[index]),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

List<CategroiesEntity> get dummyCategories =>
    List.generate(10, (index) => CategroiesEntity(name: 'dummy'));

List<ProductsEntity> get dummyProducts => List.generate(
  10,
  (index) => ProductsEntity(
    images: [imageTest, imageTest, imageTest],
    title: 'dummy',
  ),
);

const String imageTest = 'https://i.imgur.com/QKIa5tT.jpeg';
