import type { StoryObj } from '@storybook/angular-vite';
import { fn } from 'storybook/test';
import { MenuButton } from './menu-button';

// ==================================================
// Meta
// ==================================================
const meta = {
  title: 'Features/YamakageMap/Components/LayerSelector/MenuButton',
  component: MenuButton,
  args: {
    layerName: 'Standard',
    clicked: fn(),
  },
  argTypes: {
    layerName: {
      control: 'text',
    },
  },
};
export default meta;

// ==================================================
// Story
// ==================================================
type Story = StoryObj<MenuButton>;
export const Default: Story = {};

export const Satellite: Story = {
  args: {
    layerName: 'Satellite',
  },
};

export const Terrain: Story = {
  args: {
    layerName: 'Dark Mode',
  },
};
