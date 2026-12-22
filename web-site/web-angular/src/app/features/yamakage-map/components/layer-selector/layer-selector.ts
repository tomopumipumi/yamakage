import {
  Component,
  computed,
  ElementRef,
  inject,
  input,
  model,
} from '@angular/core';
import { MenuButton } from './menu-button/menu-button';
import { LayerRow } from './layer-row/layer-row';
import { MapLayerOption } from '../../yamakage-map.model';
import { ClickOutsideDirective } from '../../../../shared/directives/click-outside.directive';

@Component({
  selector: 'app-layer-selector',
  imports: [MenuButton, LayerRow, ClickOutsideDirective],
  templateUrl: './layer-selector.html',
})
export class LayerSelector {
  // ==================================================
  // Public Field
  // ==================================================
  readonly layers = input.required<MapLayerOption[]>();
  readonly currentLayerId = model.required<string>();
  readonly isMenuOpen = model<boolean>(false);

  // ==================================================
  // Private Field
  // ==================================================
  private readonly elemRef = inject(ElementRef<HTMLElement>);

  // ==================================================
  // Computed
  // ==================================================
  protected readonly currentLayer = computed(() => {
    const finded = this.layers().find((l) => l.id === this.currentLayerId());
    return finded ? finded : this.layers()[0];
  });
}
