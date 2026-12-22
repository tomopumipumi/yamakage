import { Component, computed, input, output } from '@angular/core';
import { MapLayerOption } from '../../../yamakage-map.model';

@Component({
  selector: 'app-layer-row',
  templateUrl: './layer-row.html',
})
export class LayerRow {
  // ==================================================
  // Public Field
  // ==================================================
  readonly currentId = input.required<string>();
  readonly layer = input.required<MapLayerOption>();
  readonly clicked = output<void>();

  // ==================================================
  // Protected Field
  // ==================================================
  protected isSelected = computed(() => this.currentId() === this.layer().id);
}
