import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../models/nutrition_entry.dart';

abstract class NutritionEvent extends Equatable {
  const NutritionEvent();
  @override
  List<Object?> get props => [];
}

class LoadNutritionEntries extends NutritionEvent {}

class AddNutritionEntry extends NutritionEvent {
  final NutritionEntry entry;
  const AddNutritionEntry(this.entry);
  @override
  List<Object?> get props => [entry];
}

class DeleteNutritionEntry extends NutritionEvent {
  final String id;
  const DeleteNutritionEntry(this.id);
  @override
  List<Object?> get props => [id];
}

abstract class NutritionState extends Equatable {
  const NutritionState();
  @override
  List<Object?> get props => [];
}

class NutritionInitial extends NutritionState {}

class NutritionLoading extends NutritionState {}

class NutritionLoaded extends NutritionState {
  final List<NutritionEntry> entries;

  const NutritionLoaded(this.entries);

  int get totalCalories =>
      entries.fold(0, (sum, item) => sum + item.calories);

  double get totalProtein =>
      entries.fold(0.0, (sum, item) => sum + item.proteinG);

  double get totalCarbs =>
      entries.fold(0.0, (sum, item) => sum + item.carbsG);

  double get totalFats =>
      entries.fold(0.0, (sum, item) => sum + item.fatsG);

  @override
  List<Object?> get props => [entries];
}

class NutritionError extends NutritionState {
  final String message;
  const NutritionError(this.message);
  @override
  List<Object?> get props => [message];
}

class NutritionBloc extends Bloc<NutritionEvent, NutritionState> {
  final List<NutritionEntry> _localEntries = [];

  NutritionBloc() : super(NutritionInitial()) {
    on<LoadNutritionEntries>((event, emit) {
      emit(NutritionLoading());
      emit(NutritionLoaded(List.unmodifiable(_localEntries)));
    });

    on<AddNutritionEntry>((event, emit) {
      _localEntries.insert(0, event.entry);
      emit(NutritionLoaded(List.unmodifiable(_localEntries)));
    });

    on<DeleteNutritionEntry>((event, emit) {
      _localEntries.removeWhere((item) => item.id == event.id);
      emit(NutritionLoaded(List.unmodifiable(_localEntries)));
    });
  }
}
