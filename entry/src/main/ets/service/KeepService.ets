class KeepService {
  calculateKeepInfo(records: any[]): any {
    return { task: 0, successTask: 0, expend: 0, day: 0, isSuccess: false }
  }

  async selectRecordByDate(date: number): Promise<any[]> {
    return []
  }

  async selectAllRecord(): Promise<any[]> {
    return []
  }

  insert(keepId: number, amount: number): Promise<number> {
    return Promise.resolve(0)
  }

  deleteById(id: number): Promise<number> {
    return Promise.resolve(0)
  }

  update(record: any): Promise<number> {
    return Promise.resolve(0)
  }
}

let keepService = new KeepService();
export default keepService as KeepService