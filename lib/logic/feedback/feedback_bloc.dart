import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/device_info_service.dart';
import '../../data/database/feedback_dao.dart';
import '../../data/models/feedback_entry.dart';
import '../../data/services/media_storage_service.dart';
import 'feedback_event.dart';
import 'feedback_state.dart';

class FeedbackBloc extends Bloc<FeedbackEvent, FeedbackState> {
  FeedbackBloc(this._dao, this._mediaStorage, this._deviceInfo)
    : super(const FeedbackState()) {
    on<UserDetailsChanged>((event, emit) {
      emit(
        state.copyWith(
          draft: state.draft.copyWith(
            name: event.name,
            email: event.email,
            phone: event.phone,
          ),
          status: FeedbackStatus.editing,
        ),
      );
    });
    on<IssueChanged>((event, emit) {
      emit(
        state.copyWith(
          draft: state.draft.copyWith(
            title: event.title,
            description: event.description,
          ),
          status: FeedbackStatus.editing,
        ),
      );
    });
    on<MediaAdded>((event, emit) {
      final paths = state.draft.media.map((file) => file.path).toSet();
      emit(
        state.copyWith(
          draft: state.draft.copyWith(
            media: [
              ...state.draft.media,
              ...event.files.where((f) => paths.add(f.path)),
            ],
          ),
          status: FeedbackStatus.editing,
        ),
      );
    });
    on<MediaRemoved>((event, emit) {
      emit(
        state.copyWith(
          draft: state.draft.copyWith(
            media: state.draft.media
                .where((file) => file.path != event.path)
                .toList(),
          ),
          status: FeedbackStatus.editing,
        ),
      );
    });
    on<FeedbackSubmitted>((event, emit) async {
      emit(state.copyWith(status: FeedbackStatus.saving));
      try {
        final draft = state.draft;
        final links = await _mediaStorage.save(draft.media);
        final device = await _deviceInfo.label();
        await _dao.insert(
          FeedbackEntry(
            deviceOwner: event.deviceOwner,
            userName: draft.name.trim(),
            userEmail: draft.email.trim(),
            userPhone: draft.phone.trim(),
            bugTitle: draft.title.trim(),
            userDevice: device,
            description: draft.description.trim(),
            mediaLinks: links,
            createdAt: DateTime.now().toIso8601String(),
          ),
        );
        emit(state.copyWith(status: FeedbackStatus.saved));
      } catch (error) {
        emit(
          state.copyWith(
            status: FeedbackStatus.failure,
            message: 'Could not save this feedback. ${error.toString()}',
          ),
        );
      }
    });
    on<FeedbackDraftCleared>((event, emit) {
      emit(const FeedbackState());
    });
  }

  final FeedbackDao _dao;
  final MediaStorageService _mediaStorage;
  final DeviceInfoService _deviceInfo;
}
