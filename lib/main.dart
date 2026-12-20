import 'package:contact_manager/data/data_source/contact_local_data_source.dart';
import 'package:contact_manager/data/data_source/contact_remote_data_source.dart';
import 'package:contact_manager/data/database/contact_database.dart';
import 'package:contact_manager/data/repo/contact_repo_impl.dart';
import 'package:contact_manager/presentation/bloc/contact_bloc.dart';
import 'package:contact_manager/presentation/pages/homescreen.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/background/contact_sync_worker.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initWorkmanager();

  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://dummyjson.com',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );

  if (kDebugMode) {
    dio.interceptors.add(LogInterceptor(requestBody: true, responseBody: true));
  }

  final database = ContactDatabase();
  final localDataSource = ContactLocalDataSource(database);
  final remoteDataSource = ContactRemoteDataSource(dio: dio);
  final contactRepo = ContactRepoImpl(remoteDataSource, localDataSource);
  runApp(
    RepositoryProvider(
      create: (context) => contactRepo,
      child: BlocProvider(
        create: (_) => ContactBloc(contactRepo: contactRepo),
        child: const MyApp(),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Homescreen(),
    );
  }
}
