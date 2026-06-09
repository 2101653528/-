import relationalStore from '@ohos.data.relationalStore'
import Logger from './Logger'

class DBUtil {
  rdbStore?: relationalStore.RdbStore

  initDB(context: any): Promise<void> {
    Logger.debug('DBUtil initDB called (simplified)')
    return Promise.resolve()
  }

  createTable(createSQL: string): Promise<void> {
    Logger.debug('DBUtil createTable called (simplified)')
    return Promise.resolve()
  }

  insert(tableName: string, obj: Record<string, relationalStore.ValueType>, columns: any[]): Promise<number> {
    Logger.debug('DBUtil insert called (simplified)')
    return Promise.resolve(0)
  }

  delete(predicates: relationalStore.RdbPredicates): Promise<number> {
    Logger.debug('DBUtil delete called (simplified)')
    return Promise.resolve(0)
  }

  queryForList<T>(predicates: relationalStore.RdbPredicates, columns: any[]): Promise<T[]> {
    Logger.debug('DBUtil queryForList called (simplified)')
    return Promise.resolve([])
  }

  update(obj: Record<string, relationalStore.ValueType>, columns: any[], predicates: relationalStore.RdbPredicates): Promise<number> {
    Logger.debug('DBUtil update called (simplified)')
    return Promise.resolve(0)
  }
}

let dbUtil: DBUtil = new DBUtil()
export default dbUtil as DBUtil