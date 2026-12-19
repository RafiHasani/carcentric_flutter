import 'dart:async';

import 'package:carcentric/presentation/blocs/cubits/app_theme_cubit.dart';
import 'package:carcentric/presentation/blocs/cubits/search_cubit.dart';
import 'package:carcentric/presentation/blocs/states/search_state.dart';
import 'package:carcentric/presentation/widgets/hide_keyboard_widget.dart';
import 'package:carcentric/presentation/widgets/loader_widget.dart';
import 'package:carcentric/presentation/widgets/search_page_card_widget.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class SearchPage extends StatefulWidget {
  static const String path = '/search';

  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => SearchPageState();
}

class SearchPageState extends State<SearchPage> {
  final TextEditingController searchController = TextEditingController();

  Timer? _debounceTimer;

  @override
  void initState() {
    super.initState();
    searchController.addListener(_onSearchChange);
  }

  void _onSearchChange() {
    final String text = searchController.text.trim();

    _debounceTimer?.cancel();

    if (text.isEmpty) {
      return;
    }
    _debounceTimer = Timer(const Duration(seconds: 1), () async {
      if (!mounted) return;
      await context.read<SearchCubit>().searchCar(text);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<AppThemeCubit>().state.themeData;

    return HideKeyboardWidget(
      child: BlocBuilder<SearchCubit, SearchState>(
        builder: (context, state) {
          final searchedCars = state.searchResult ?? [];

          return LoaderWidget(
            isLoading: state.apiCallStatus == SearchApiState.searchingCar,
            child: Scaffold(
              extendBody: true,
              body: SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      TextField(
                        controller: searchController,
                        maxLines: 1,
                        decoration: InputDecoration(
                          prefixIcon: Icon(
                            Icons.search_outlined,
                            color: theme.primaryColor,
                          ),
                          hintText: "Search for Car",
                        ),
                      ),
                      8.verticalSpace,
                      searchedCars.isEmpty
                          ? Expanded(
                              child: Center(
                                heightFactor: 20,
                                child: Text(
                                  textAlign: .center,
                                  " No item to show! \n type something in searchbar ",
                                ),
                              ),
                            )
                          : Expanded(
                              child: GridView.builder(
                                itemCount: searchedCars.length,
                                itemBuilder: (context, index) {
                                  final item = searchedCars[index];
                                  return SearchPageCardWidget(item: item);
                                },
                                gridDelegate:
                                    SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 2,
                                      childAspectRatio: 0.6,
                                      mainAxisSpacing: 4.w,
                                    ),
                              ),
                            ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    searchController.removeListener(_onSearchChange);
    searchController.dispose();
    _debounceTimer?.cancel();
    super.dispose();
  }
}
