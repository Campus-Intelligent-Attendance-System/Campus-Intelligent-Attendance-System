import { GeoFence, LocationPoint } from '../model/AttendanceModels';

export class LocationService {
  static getMockCurrentLocation(): LocationPoint {
    return { latitude: 31.23052, longitude: 121.47383 };
  }

  static getMockOutsideLocation(): LocationPoint {
    return { latitude: 31.23690, longitude: 121.48220 };
  }

  static distanceMeters(from: LocationPoint, to: LocationPoint): number {
    const radius: number = 6371000;
    const lat1: number = from.latitude * Math.PI / 180;
    const lat2: number = to.latitude * Math.PI / 180;
    const deltaLat: number = (to.latitude - from.latitude) * Math.PI / 180;
    const deltaLng: number = (to.longitude - from.longitude) * Math.PI / 180;
    const a: number = Math.sin(deltaLat / 2) * Math.sin(deltaLat / 2) +
      Math.cos(lat1) * Math.cos(lat2) *
      Math.sin(deltaLng / 2) * Math.sin(deltaLng / 2);
    const c: number = 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a));
    return Math.round(radius * c);
  }

  static inFence(location: LocationPoint, fence: GeoFence): boolean {
    const center: LocationPoint = { latitude: fence.latitude, longitude: fence.longitude };
    return LocationService.distanceMeters(location, center) <= fence.radiusMeters;
  }
}

