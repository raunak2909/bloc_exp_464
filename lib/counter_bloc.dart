import 'package:bloc_exp_464/counter_event.dart';
import 'package:bloc_exp_464/counter_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterBloc extends Bloc<CounterEvent, CounterState>{
  CounterBloc() : super(CounterState(counter: 0)){

    on<IncrementCountEvent>((event, emit){
      emit(CounterState(counter: state.counter+1));
    });

    on<DecrementCountEvent>((event, emit){
      if(state.counter>0){
        emit(CounterState(counter: state.counter-1));
      }
    });

  }

}