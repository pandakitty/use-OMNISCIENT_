import { getManifestCount } from '../src/lib/spatial_engine.js';
test('Provenance chain is missing intermediate stages!', () => {
  expect(getManifestCount()).toBe(4);
});
