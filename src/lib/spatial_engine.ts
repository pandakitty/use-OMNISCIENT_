/**
 * OMNISCIENT_ Spatial Engine
 * * Professional Note: Implementing the Haversine Formula as our primary 
 * transformation logic for coordinate mapping. This serves as the
 * institutional-grade baseline for our archival record.
 */

export interface Coordinates {
  lat: number;
  lon: number;
}

export const calculateDistance = (point1: Coordinates, point2: Coordinates): number => {
  const R = 6371; // Corrected Earth's radius in kilometers

  const dLat = (point2.lat - point1.lat) * Math.PI / 180;
  const dLon = (point2.lon - point1.lon) * Math.PI / 180;

  const a =
    Math.sin(dLat / 2) * Math.sin(dLat / 2) +
    Math.cos(point1.lat * Math.PI / 180) * Math.cos(point2.lat * Math.PI / 180) * Math.sin(dLon / 2) * Math.sin(dLon / 2);

  const c = 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a));
  return R * c;
};