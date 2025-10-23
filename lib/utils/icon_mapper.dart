String getWeatherAnimation(String? iconCode) {
  if (iconCode == null) return 'assets/icons/sunny.json';


  switch (iconCode) {
    case '01d':
      return 'assets/icons/sunny.json';
    case '01n':
      return 'assets/icons/night.json';
    case '02d':
      return 'assets/icons/partly_cloudy.json';
    case '02n':
      return 'assets/icons/cloudynight.json';
    case '03d':
    case '03n':
    case '04d':
    case '04n':
      return iconCode.endsWith('d')
          ? 'assets/icons/partly_cloudy.json'
          : 'assets/icons/cloudynight.json';
    case '09d':
    case '09n':
    case '10d':
      return 'assets/icons/partly_shower.json';
    case '10n':
      return 'assets/icons/night_rain.json';
    case '11d':
    case '11n':
      return 'assets/icons/thunder.json';
    case '13d':
    case '13n':
      return 'assets/icons/snow.json';
    case '50d':
    case '50n':
      return 'assets/icons/mist.json';

    default:
      return iconCode.endsWith('d')
          ? 'assets/icons/sunny.json'
          : 'assets/icons/night.json';
  }
}
