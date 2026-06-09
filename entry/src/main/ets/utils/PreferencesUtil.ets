import Logger from './Logger'

class PreferenceUtil {
  loadPreference(context: any): void {
    Logger.debug('PreferenceUtil loadPreference called (simplified)')
  }

  putPreferenceValue(key: string, value: any): void {
    Logger.debug('PreferenceUtil putPreferenceValue called (simplified)')
  }

  getPreferenceValue(key: string, defaultValue: any): any {
    Logger.debug('PreferenceUtil getPreferenceValue called (simplified)')
    return defaultValue
  }
}

const preferenceUtil = new PreferenceUtil()
export default preferenceUtil as PreferenceUtil