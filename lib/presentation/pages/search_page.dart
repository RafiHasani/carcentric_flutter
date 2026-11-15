import 'dart:async';

import 'package:carcentric/core/app_providers/app_theme_data_provider.dart';
import 'package:carcentric/presentation/widgets/hide_keyboard_widget.dart';
import 'package:carcentric/presentation/widgets/loader_widget.dart';
import 'package:carcentric/presentation/providers/search_provider.dart';
import 'package:carcentric/presentation/widgets/search_page_card_widget.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SearchPage extends ConsumerStatefulWidget {
  static const String path = '/search';

  const SearchPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => SearchPageState();
}

class SearchPageState extends ConsumerState<SearchPage> {
  final TextEditingController searchController = .new();

  Timer? _debounceTimer;

  @override
  void initState() {
    super.initState();

    searchController.addListener(_onSearchChange);
  }

  void _onSearchChange() {
    String text = searchController.text.trim();

    _debounceTimer?.cancel();

    if (text.isEmpty) {
      return;
    }
    _debounceTimer = Timer(const Duration(seconds: 1), () async {
      await ref.read(searchPageProvider.notifier).searchCar(text);
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = ref.watch(searchPageProvider);
    final searchedCars = ref.watch(searchPageProvider).searchResult ?? [];

    final theme = ref.watch(appThemeDataProvider);
    return HideKeyboardWidget(
      child: LoaderWidget(
        isLoading: provider.apiCallStatus == .searchingCar,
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
