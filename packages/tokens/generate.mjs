import {readFileSync,writeFileSync} from 'node:fs';
const path = name => new URL(name, import.meta.url);
const {display, glowRadius, glowOpacity, themes} = JSON.parse(readFileSync(path('themes.json')));
const dart = ["// Создано tokens/generate.mjs", "part of 'signal_ui.dart';",
  "const _display = 'packages/signal_ui/"+display+"';",
  'const _glowRadius = '+glowRadius+'.0;', 'const _glowOpacity = '+glowOpacity+';'];
const css = ['/* Создано tokens/generate.mjs */', '[data-signal] {',
  '  --signal-display: Signal'+display+';', '  --signal-glow: 0 0 '+glowRadius+'px color-mix(in srgb, var(--signal-accent) '+glowOpacity*100+'%, transparent);','}'];
for (const [mode, values] of Object.entries(themes)) {
  css.push('[data-signal="'+mode+'"] {');
  dart.push('const _'+mode+' = (');
  for (const [key,value] of Object.entries(values)) {
    const size = key === 'radius';
    css.push('  --signal-'+key+': '+(size ? value+'px' : '#'+value)+';');
    dart.push('  '+key+': '+(size ? value+'.0' : '0xff'+value)+',');
  }
  dart.push(');');
  css.push('}');
}
writeFileSync(path('../signal_ui/lib/tokens.g.dart'),dart.join('\n')+'\n');
writeFileSync(path('../signal-react/tokens.css'),css.join('\n')+'\n');
