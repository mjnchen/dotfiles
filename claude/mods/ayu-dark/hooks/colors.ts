import { makeColors } from './make-colors.js'

// github.com/ayu-theme/ayu-colors (MIT): Dark for dark mode, Light for light mode
export const definition: Parameters<typeof makeColors>[0] = {
  label: 'Ayu Dark',
  codeTheme: { dark: 'ayu-dark', light: 'github-light' },
  // top-level roles = dark mode; light overrides in light.roles below
  // accent is Ayu blue (entity color) rather than its gold, which felt too yellow
  roles: { accent: '#59c2ff', danger: '#f07178', success: '#aad94c', warning: '#ff8f40', pro: '#d2a6ff' },
  dark: {
    gray: {
      anchors: {
        'surface-0': '#0b0e14',
        'surface-1': '#0d1017',
        'surface-2': '#0f131a',
        'surface-3': '#131721',
        'text-primary': '#bfbdb6',
        'text-secondary': '#acb6bf',
        'text-muted': '#8a9199',
      },
    },
    git: { added: '#7fd962', removed: '#f26d78', modified: '#73b8ff', merged: '#d2a6ff', conflicting: '#ff8f40' },
  },
  light: {
    roles: { accent: '#399ee6', danger: '#e65050', success: '#86b300', warning: '#f2ae49', pro: '#a37acc' },
    gray: {
      anchors: {
        // light ramp runs darkest (surface-0) to lightest; Ayu Light's editor
        // background (#fcfcfc) is the lightest, so it sits at surface-2/3
        'surface-0': '#e7eaed',
        'surface-1': '#f3f4f5',
        'surface-2': '#fcfcfc',
        'surface-3': '#fcfcfc',
        'text-primary': '#5c6166',
        'text-secondary': '#6b7177',
        'text-muted': '#787b80',
      },
    },
    git: { added: '#6cbf43', removed: '#ff7383', modified: '#478acc', merged: '#a37acc', conflicting: '#fa8d3e' },
  },
}

export const { theme, problems } = makeColors(definition)
