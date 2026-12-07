import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class AppDatabase {
  AppDatabase._();
  static final AppDatabase instance = AppDatabase._();
  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    final dbPath = await getDatabasesPath();
    _database = await openDatabase(join(dbPath, 'sr_auto.db'),
      version: 1,
      onConfigure: (db) async => db.execute('PRAGMA foreign_keys = ON'),
      onCreate: (db, version) async {
        await db.execute("CREATE TABLE users(id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT NOT NULL, email TEXT NOT NULL UNIQUE, password TEXT NOT NULL, role TEXT NOT NULL CHECK(role IN ('cliente','admin')))");
        await db.execute("CREATE TABLE vehicles(id INTEGER PRIMARY KEY AUTOINCREMENT, user_id INTEGER NOT NULL, plate TEXT NOT NULL UNIQUE, model TEXT NOT NULL, year INTEGER, FOREIGN KEY(user_id) REFERENCES users(id) ON DELETE CASCADE)");
        await db.execute("CREATE TABLE services(id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT NOT NULL, description TEXT NOT NULL, price REAL NOT NULL DEFAULT 0, active INTEGER NOT NULL DEFAULT 1)");
        await db.execute("CREATE TABLE appointments(id INTEGER PRIMARY KEY AUTOINCREMENT, user_id INTEGER NOT NULL, vehicle_id INTEGER NOT NULL, service_id INTEGER NOT NULL, scheduled_at TEXT NOT NULL, status TEXT NOT NULL DEFAULT 'Pendente', notes TEXT, FOREIGN KEY(user_id) REFERENCES users(id), FOREIGN KEY(vehicle_id) REFERENCES vehicles(id), FOREIGN KEY(service_id) REFERENCES services(id))");
        await db.execute("CREATE TABLE work_orders(id INTEGER PRIMARY KEY AUTOINCREMENT, appointment_id INTEGER, opened_at TEXT NOT NULL, description TEXT NOT NULL, status TEXT NOT NULL DEFAULT 'Aberta', total REAL NOT NULL DEFAULT 0, FOREIGN KEY(appointment_id) REFERENCES appointments(id))");
        await db.insert('users', {'name':'Administrador S&R','email':'admin@srauto.com','password':'123456','role':'admin'});
        await db.insert('users', {'name':'Cliente Demonstração','email':'cliente@srauto.com','password':'123456','role':'cliente'});
        for (final s in [
          ['Troca de óleo','Troca de óleo e filtro do motor.'],
          ['Freios','Inspeção e manutenção do sistema de freios.'],
          ['Suspensão','Verificação dos componentes da suspensão.'],
          ['Diagnóstico eletrônico','Leitura e análise de falhas eletrônicas.'],
          ['Retífica de disco','Avaliação e retífica de disco de freio.'],
        ]) { await db.insert('services', {'name':s[0],'description':s[1],'price':0.0}); }
      });
    return _database!;
  }

  Future<Map<String,Object?>?> login(String email,String password) async {
    final rows = await (await database).query('users',
      where:'LOWER(email)=LOWER(?) AND password=?',whereArgs:[email.trim(),password],limit:1);
    return rows.isEmpty ? null : rows.first;
  }
  Future<void> register(String name,String email,String password) async =>
    (await database).insert('users', {'name':name.trim(),'email':email.trim().toLowerCase(),'password':password,'role':'cliente'});
  Future<List<Map<String,Object?>>> services() async =>
    (await database).query('services',where:'active=1',orderBy:'name');
  Future<void> addService(String name,String description) async =>
    (await database).insert('services',{'name':name.trim(),'description':description.trim(),'price':0.0});
  Future<List<Map<String,Object?>>> vehicles(int userId) async =>
    (await database).query('vehicles',where:'user_id=?',whereArgs:[userId],orderBy:'model');
  Future<void> addVehicle(int userId,String plate,String model,int? year) async =>
    (await database).insert('vehicles',{'user_id':userId,'plate':plate.trim().toUpperCase(),'model':model.trim(),'year':year});
  Future<void> createAppointment({required int userId,required int vehicleId,required int serviceId,required DateTime date,String? notes}) async =>
    (await database).insert('appointments',{'user_id':userId,'vehicle_id':vehicleId,'service_id':serviceId,'scheduled_at':date.toIso8601String(),'status':'Pendente','notes':notes});
  Future<List<Map<String,Object?>>> appointments({int? userId}) async {
    final where = userId == null ? '' : 'WHERE a.user_id=?';
    return (await database).rawQuery('SELECT a.*,s.name AS service_name,v.model AS vehicle_model,v.plate,u.name AS customer_name FROM appointments a JOIN services s ON s.id=a.service_id JOIN vehicles v ON v.id=a.vehicle_id JOIN users u ON u.id=a.user_id $where ORDER BY a.scheduled_at DESC',userId == null ? null : [userId]);
  }
  Future<void> updateAppointmentStatus(int id,String status) async =>
    (await database).update('appointments',{'status':status},where:'id=?',whereArgs:[id]);
  Future<List<Map<String,Object?>>> customers() async =>
    (await database).query('users',where:"role='cliente'",orderBy:'name');
}
