export type MapLayerType = 'osm' | 'satellite' | 'dark';

export interface MapLayerOption {
  id: MapLayerType;
  name: string;
  url: string;
  attr: string;
}
