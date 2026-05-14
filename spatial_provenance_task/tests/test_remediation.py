import unittest
# Import your actual coordinate engine
from src.engine import transformation_coordinates 

class TestProvenance(unittest.TestCase):
    def test_provenance_chain_integrity(self):
        # 1. Run a 4-stage transformation using your real function
        manifest = transformation_coordinates.run_recursive_transform(stages=4)
        
        # 2. Extract the actual count from the result
        manifest_count = len(manifest.get('chain', []))
        
        # 3. Assert that it actually equals 4
        self.assertEqual(manifest_count, 4, "Provenance chain is missing intermediate stages!")