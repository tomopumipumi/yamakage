import { Position } from './calculate.models';
import { DEFAULT_LAT, DEFAULT_LNG } from './calculate.const';
import { patchState, signalStore, withMethods, withState } from '@ngrx/signals';

interface CalculateState {
  position: Position;
}

export const CalculateStore = signalStore(
  { providedIn: 'root' },
  withState<CalculateState>({
    position: { lat: DEFAULT_LAT, lng: DEFAULT_LNG },
  }),
  withMethods((store) => ({
    setPosition(position: Position) {
      patchState(store, { position });
    },
  })),
);
