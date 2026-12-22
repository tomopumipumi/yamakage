import {
  componentWrapperDecorator,
  Meta,
  StoryObj,
} from '@storybook/angular-vite';
import { LayerRow } from './layer-row';
import { fn } from 'storybook/test';
import { MapLayerOption } from '../../../yamakage-map.model';

// ==================================================
// Mock
// ==================================================
const mockLayer: MapLayerOption = {
  id: 'standard',
  name: 'Standard',
  url: '',
  attr: '',
};

// ==================================================
// Meta
// ==================================================
const meta: Meta<LayerRow> = {
  title: 'Features/YamakageMap/Components/LayerSelector/LayerRow',
  component: LayerRow,
  tags: ['autodocs'],
  decorators: [
    componentWrapperDecorator(
      (story) =>
        `<div class="w-64 bg-slate-900 rounded-xl border border-slate-700 overflow-hidden">${story}</div>`,
    ),
  ],
  args: {
    layer: mockLayer,
    clicked: fn(),
  },
};
export default meta;

// ==================================================
// Stories
// ==================================================
type Story = StoryObj<LayerRow>;
export const Default: Story = {
  args: {
    currentId: 'hoge',
  },
};

export const Selected: Story = {
  args: {
    currentId: 'standard',
  },
};

export const LongName: Story = {
  args: {
    currentId: 'standard',
    layer: {
      ...mockLayer,
      name: '国土地理院 陰影起伏図（高解像度・広域版）',
    },
  },
};
