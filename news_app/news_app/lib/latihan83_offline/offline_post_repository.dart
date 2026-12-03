import '../core/api_exception.dart';
import '../latihan72_dio/post_repository.dart';
import '../models/post.dart';
import 'post_local_repository.dart';


class PostsResult {
  const PostsResult({
    required this.posts,
    required this.dariCache,
    this.updatedAt,
    this.pesanError,
  });

  final List<Post> posts;
  final bool dariCache;
  final DateTime? updatedAt;
  final String? pesanError; 
}

class OfflinePostRepository {
  OfflinePostRepository({required this.local, required this.remote});

  final PostLocalRepository local;
  final PostRepository remote; 

  Stream<PostsResult> watchPosts() async* {

    final cached = local.getAll();
    if (cached.isNotEmpty) {
      yield PostsResult(
        posts: cached,
        dariCache: true,
        updatedAt: local.lastUpdated,
      );
    }

    try {
      
      final fresh = await remote.getPosts();
      await local.saveAll(fresh);

      yield PostsResult(
        posts: local.getAll(),
        dariCache: false,
        updatedAt: local.lastUpdated,
      );
    } on ApiException catch (e) {
      if (cached.isEmpty) rethrow; 
      yield PostsResult(
        posts: cached,
        dariCache: true,
        updatedAt: local.lastUpdated,
        pesanError: e.message,
      );
    }
  }
}