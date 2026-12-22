import { Component, effect, inject, signal } from '@angular/core';
import { LeafletDirective } from '@bluehalo/ngx-leaflet';
import { CalculateStore } from '../calculate/calculate.store';
import * as L from 'leaflet';
import { YamakageMapStore } from './yamakage-map.store';

@Component({
  selector: 'app-yamakage-map',
  imports: [LeafletDirective],
  templateUrl: `./yamakage-map.html`,
})
export class YamakageMap {
  // ==================================================
  // DI
  // ==================================================
  private readonly calcStore = inject(CalculateStore);
  private readonly mapStore = inject(YamakageMapStore);

  // ==================================================
  // Protected Field
  // ==================================================
  protected readonly map = signal<L.Map | null>(null);
  protected readonly mapOptions: L.MapOptions = {
    center: L.latLng(
      this.calcStore.position().lat,
      this.calcStore.position().lng,
    ),
    zoom: this.mapStore.zoom(),
    zoomControl: false,
  };
  protected readonly zoom = this.mapStore.zoom;

  // ==================================================
  // Constructor
  // ==================================================
  constructor() {
    effect(() => {
      const map = this.map();
      const pos = this.calcStore.position();
      if (map && pos) map.panTo([pos.lat, pos.lng], { animate: true });
    });
  }

  protected onMapClick(event: L.LeafletMouseEvent): void {
    this.calcStore.setPosition({
      lat: event.latlng.lat,
      lng: event.latlng.lng,
    });
  }

  protected onZoomChange(zoom: number): void {
    this.mapStore.setZoom(zoom);
  }
}
