import { MapLayerType } from './yamakage-map.model';
import { DEFAULT_ZOOM } from './yamakage-map.const';
import { patchState, signalStore, withMethods, withState } from '@ngrx/signals';

interface YamakageMapState {
  currentLayerId: MapLayerType;
  zoom: number;
}

export const YamakageMapStore = signalStore(
  { providedIn: 'root' },
  withState<YamakageMapState>({
    currentLayerId: 'osm',
    zoom: DEFAULT_ZOOM,
  }),
  withMethods((store) => ({
    currentLayerId(currentLayerId: MapLayerType) {
      patchState(store, { currentLayerId });
    },
    setZoom(zoom: number) {
      patchState(store, { zoom });
    },
  })),
);
