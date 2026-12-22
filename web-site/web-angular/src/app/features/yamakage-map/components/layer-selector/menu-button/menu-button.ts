import { Component, input, output } from '@angular/core';
import { LucideLayers } from '@lucide/angular';

@Component({
  selector: 'app-menu-button',
  imports: [LucideLayers],
  templateUrl: './menu-button.html',
})
export class MenuButton {
  layerName = input.required<string>();
  clicked = output<void>();
}
