import unittest
# Update this import path based on the actual file structure in your src/ folder
from src.lib.spatial_engine import get_manifest_count 

class TestRemediation(unittest.TestCase):
    def test_provenance_chain_integrity(self):
        # Call the actual function from your engine
        manifest_count = get_manifest_count() 
        
        # This will now check the real value returned by your code
        self.assertEqual(manifest_count, 4, 'Provenance chain is missing intermediate stages!')

if __name__ == '__main__':
    unittest.main()