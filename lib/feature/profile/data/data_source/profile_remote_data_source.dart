import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:tala_app/core/model/user_model.dart';
import 'package:tala_app/feature/profile/domain/params/pinecone_param.dart';

abstract class ProfileRemoteDataSource {
  Future<Unit> saveUserInFireStore(UserModel user);
  Future<List<double>> createVectorWithAI(String prompt);
  Future<Unit> storeVectorInPinecone(PineconeParam param);
}

class ProfileRemoteDataSourceImpl extends ProfileRemoteDataSource {
  @override
  Future<Unit> saveUserInFireStore(UserModel user) async {
    await FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .set(await user.toMap(), SetOptions(merge: true));
    return unit;
  }

  @override
  Future<List<double>> createVectorWithAI(String prompt) async {
    // final data = {'model': 'text-embedding-3-small', 'input': prompt};
    // final response = await DioHelper.postData(
    //   url: Endpoints.openAiUrl,
    //   data: data,
    //   token: AppConstant.apiKeyOpenAi,
    // );
    // return List<double>.from(response.data['data'][0]['embedding']);
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      throw FirebaseFunctionsException(
        code: 'unauthenticated',
        message: 'Login required',
      );
    }

    // await user.getIdToken(true);

    final functions = FirebaseFunctions.instanceFor(region: 'us-central1');
    final callable = functions.httpsCallable('createEmbedding');
    final result = await callable.call({'prompt': prompt});

    final List<double> embeddingVector = List<double>.from(
      result.data['embedding'],
    );

    return embeddingVector;
  }

  @override
  Future<Unit> storeVectorInPinecone(PineconeParam param) async {
    // final data = {
    //   'vectors': [
    //     {
    //       'id': param.user.uid,
    //       'values': param.vector,
    //       'metadata': param.user.toMapPinecone(),
    //     },
    //   ],
    //   'namespace': AppConstant.kPineconeNameSpaceMatchUser,
    // };
    // await DioHelper.postData(
    //   url: Endpoints.pineconeIndexUrl,
    //   data: data,
    //   apiKey: AppConstant.pineconeApiKey,
    // );
    // return unit;
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      throw FirebaseFunctionsException(
        code: 'unauthenticated',
        message: 'Login required',
      );
    }
    final functions = FirebaseFunctions.instanceFor(region: 'us-central1');
    final callable = functions.httpsCallable('storeVector');
    await callable.call({
      'values': param.vector,
      'id': param.user.uid,
      'metadata': param.user.toMapPinecone(),
    });

    return unit;
  }
}
