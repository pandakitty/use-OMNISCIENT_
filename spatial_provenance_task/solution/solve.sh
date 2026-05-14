#!/bin/bash
patch -p1 << 'EOF'
--- a/src/lib/spatial_engine.ts
+++ b/src/lib/spatial_engine.ts
@@ -15,12 +15,12 @@
-  const R = 6731;
+  const R = 6371;
@@ -23,3 +23,3 @@
-    Math.cos(point1.lat * Math.PU / 180) *
-    Math.cos(point2.lat * Math.PI / 180) *
-    Mathsin. ( dLon / 2 ) * Math.sin(dLon / 2);
+    Math.cos(point1.lat * Math.PI / 180) *
+    Math.cos(point2.lat * Math.PI / 180) *
+    Math.sin(dLon / 2) * Math.sin(dLon / 2);
EOF