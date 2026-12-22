import type { Meta, StoryObj } from '@storybook/angular-vite';
import { LayerSelector } from './layer-selector';
import { MapLayerOption } from '../../yamakage-map.model';

// ==================================================
// Mock
// ==================================================
const MOCK_LAYERS: MapLayerOption[] = [
  { id: 'osm', name: 'Standard', url: '', attr: '' },
  { id: 'satellite', name: 'Satellite', url: '', attr: '' },
  { id: 'Standard', name: 'Dark Mode', url: '', attr: '' },
];

// ==================================================
// Meta
// ==================================================
const meta: Meta<LayerSelector> = {
  title: 'Features/YamakageMap/Components/LayerSelector',
  component: LayerSelector,
  tags: ['autodocs'],
  argTypes: {
    currentLayerId: {
      control: 'select',
      options: MOCK_LAYERS.map((l) => l.id),
    },
    isMenuOpen: {
      control: 'boolean',
    },
  },
  args: {
    layers: MOCK_LAYERS,
    currentLayerId: MOCK_LAYERS[0].id,
    isMenuOpen: false,
  },
};
export default meta;

// ==================================================
// Stories
// ==================================================
type Story = StoryObj<LayerSelector>;
export const Default: Story = {};

export const MenuOpen: Story = {
  args: {
    isMenuOpen: true,
  },
};

export const SelectedAnotherLayer: Story = {
  args: {
    currentLayerId: MOCK_LAYERS[1].id,
    isMenuOpen: true,
  },
};
