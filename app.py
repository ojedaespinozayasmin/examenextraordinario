from flask import Flask, jsonify, request
from flask_sqlalchemy import SQLAlchemy
from flasgger import Swagger

app = Flask(__name__)

# Configuración
app.config['SQLALCHEMY_DATABASE_URI'] = 'sqlite:///proyecto_academy.db'
app.config['SQLALCHEMY_TRACK_MODIFICATIONS'] = False
app.config['SWAGGER'] = {
    'title': 'API Academia - CRUD Completo',
    'uiversion': 3,
    'specs_route': '/docs'
}

db = SQLAlchemy(app)
swagger = Swagger(app)

# ========== MODELOS ==========
class Category(db.Model):
    __tablename__ = 'category'
    id = db.Column(db.Integer, primary_key=True)
    name = db.Column(db.String(100), nullable=False, unique=True)
    courses = db.relationship('Course', backref='category', lazy=True, cascade='all, delete-orphan')

class Course(db.Model):
    __tablename__ = 'course'
    id = db.Column(db.Integer, primary_key=True)
    name = db.Column(db.String(100), nullable=False)
    category_id = db.Column(db.Integer, db.ForeignKey('category.id'), nullable=False)

class Student(db.Model):
    __tablename__ = 'student'
    id = db.Column(db.Integer, primary_key=True)
    name = db.Column(db.String(100), nullable=False)
    courses = db.relationship('Course', secondary='enrollment', backref='students')

class Enrollment(db.Model):
    __tablename__ = 'enrollment'
    student_id = db.Column(db.Integer, db.ForeignKey('student.id'), primary_key=True)
    course_id = db.Column(db.Integer, db.ForeignKey('course.id'), primary_key=True)

# ========== ENDPOINTS CONSULTA (GET) ==========

@app.route('/categories', methods=['GET'])
def get_categories():
    categories = Category.query.all()
    return jsonify([{'id': c.id, 'name': c.name} for c in categories])

@app.route('/categories/<int:id>/courses', methods=['GET'])
def get_courses_by_category(id):
    category = Category.query.get_or_404(id)
    return jsonify([{'id': c.id, 'name': c.name} for c in category.courses])

@app.route('/categories/<int:id>/courses/count', methods=['GET'])
def count_courses_in_category(id):
    category = Category.query.get_or_404(id)
    return jsonify({'category': category.name, 'total_courses': len(category.courses)})

@app.route('/courses', methods=['GET'])
def get_courses():
    courses = Course.query.all()
    return jsonify([{'id': c.id, 'name': c.name, 'category_id': c.category_id} for c in courses])

@app.route('/courses/<int:id>/students', methods=['GET'])
def get_students_in_course(id):
    course = Course.query.get_or_404(id)
    return jsonify([{'id': s.id, 'name': s.name} for s in course.students])

@app.route('/students', methods=['GET'])
def get_students():
    students = Student.query.all()
    return jsonify([{'id': s.id, 'name': s.name} for s in students])

@app.route('/students/<int:id>/courses', methods=['GET'])
def get_courses_of_student(id):
    student = Student.query.get_or_404(id)
    return jsonify([{'id': c.id, 'name': c.name} for c in student.courses])

@app.route('/enrollments', methods=['GET'])
def get_enrollments():
    students = Student.query.all()
    result = []
    for student in students:
        result.append({
            'student': student.name,
            'courses': [c.name for c in student.courses]
        })
    return jsonify(result)

# ========== ENDPOINTS CREAR (POST) ==========

@app.route('/categories', methods=['POST'])
def create_category():
    data = request.get_json()
    if not data or 'name' not in data:
        return jsonify({'error': 'Se requiere nombre'}), 400
    
    if Category.query.filter_by(name=data['name']).first():
        return jsonify({'error': 'La categoría ya existe'}), 400
    
    category = Category(name=data['name'])
    db.session.add(category)
    db.session.commit()
    return jsonify({'id': category.id, 'name': category.name}), 201

@app.route('/courses', methods=['POST'])
def create_course():
    data = request.get_json()
    if not data or 'name' not in data or 'category_id' not in data:
        return jsonify({'error': 'Se requiere nombre y category_id'}), 400
    
    category = Category.query.get(data['category_id'])
    if not category:
        return jsonify({'error': 'Categoría no existe'}), 404
    
    course = Course(name=data['name'], category_id=data['category_id'])
    db.session.add(course)
    db.session.commit()
    return jsonify({'id': course.id, 'name': course.name, 'category_id': course.category_id}), 201

@app.route('/students', methods=['POST'])
def create_student():
    data = request.get_json()
    if not data or 'name' not in data:
        return jsonify({'error': 'Se requiere nombre'}), 400
    
    student = Student(name=data['name'])
    db.session.add(student)
    db.session.commit()
    return jsonify({'id': student.id, 'name': student.name}), 201

@app.route('/enrollments', methods=['POST'])
def create_enrollment():
    data = request.get_json()
    if not data or 'student_id' not in data or 'course_id' not in data:
        return jsonify({'error': 'Se requiere student_id y course_id'}), 400
    
    student = Student.query.get(data['student_id'])
    course = Course.query.get(data['course_id'])
    
    if not student or not course:
        return jsonify({'error': 'Alumno o curso no existe'}), 404
    
    # Verificar si ya existe la inscripción
    existing = Enrollment.query.get((data['student_id'], data['course_id']))
    if existing:
        return jsonify({'error': 'El alumno ya está inscrito en este curso'}), 400
    
    enrollment = Enrollment(student_id=data['student_id'], course_id=data['course_id'])
    db.session.add(enrollment)
    db.session.commit()
    return jsonify({'message': 'Inscripción exitosa', 'student': student.name, 'course': course.name}), 201

# ========== ENDPOINTS ACTUALIZAR (PUT) ==========

@app.route('/categories/<int:id>', methods=['PUT'])
def update_category(id):
    category = Category.query.get_or_404(id)
    data = request.get_json()
    if not data or 'name' not in data:
        return jsonify({'error': 'Se requiere nombre'}), 400
    
    category.name = data['name']
    db.session.commit()
    return jsonify({'id': category.id, 'name': category.name})

@app.route('/courses/<int:id>', methods=['PUT'])
def update_course(id):
    course = Course.query.get_or_404(id)
    data = request.get_json()
    if 'name' in data:
        course.name = data['name']
    if 'category_id' in data:
        category = Category.query.get(data['category_id'])
        if not category:
            return jsonify({'error': 'Categoría no existe'}), 404
        course.category_id = data['category_id']
    
    db.session.commit()
    return jsonify({'id': course.id, 'name': course.name, 'category_id': course.category_id})

@app.route('/students/<int:id>', methods=['PUT'])
def update_student(id):
    student = Student.query.get_or_404(id)
    data = request.get_json()
    if not data or 'name' not in data:
        return jsonify({'error': 'Se requiere nombre'}), 400
    
    student.name = data['name']
    db.session.commit()
    return jsonify({'id': student.id, 'name': student.name})

# ========== ENDPOINTS ELIMINAR (DELETE) ==========

@app.route('/categories/<int:id>', methods=['DELETE'])
def delete_category(id):
    category = Category.query.get_or_404(id)
    db.session.delete(category)
    db.session.commit()
    return jsonify({'message': 'Categoría eliminada'})

@app.route('/courses/<int:id>', methods=['DELETE'])
def delete_course(id):
    course = Course.query.get_or_404(id)
    db.session.delete(course)
    db.session.commit()
    return jsonify({'message': 'Curso eliminado'})

@app.route('/students/<int:id>', methods=['DELETE'])
def delete_student(id):
    student = Student.query.get_or_404(id)
    db.session.delete(student)
    db.session.commit()
    return jsonify({'message': 'Alumno eliminado'})

@app.route('/enrollments', methods=['DELETE'])
def delete_enrollment():
    data = request.get_json()
    if not data or 'student_id' not in data or 'course_id' not in data:
        return jsonify({'error': 'Se requiere student_id y course_id'}), 400
    
    enrollment = Enrollment.query.get((data['student_id'], data['course_id']))
    if not enrollment:
        return jsonify({'error': 'Inscripción no existe'}), 404
    
    db.session.delete(enrollment)
    db.session.commit()
    return jsonify({'message': 'Inscripción eliminada'})

# ========== INICIAR SERVIDOR ==========
if __name__ == '__main__':
    with app.app_context():
        db.create_all()
    print("\n" + "="*50)
    print("🎓 API ACADÉMICA CON CRUD COMPLETO")
    print("="*50)
    print(f"📡 Servidor corriendo en: http://localhost:8000")
    print(f"📚 Documentación Swagger: http://localhost:8000/docs")
    print("\n📋 ENDPOINTS DISPONIBLES:")
    print("   GET    /categories           - Ver categorías")
    print("   POST   /categories           - Crear categoría")
    print("   PUT    /categories/{id}      - Actualizar categoría")
    print("   DELETE /categories/{id}      - Eliminar categoría")
    print("   GET    /courses              - Ver cursos")
    print("   POST   /courses              - Crear curso")
    print("   PUT    /courses/{id}         - Actualizar curso")
    print("   DELETE /courses/{id}         - Eliminar curso")
    print("   GET    /students             - Ver alumnos")
    print("   POST   /students             - Crear alumno")
    print("   PUT    /students/{id}        - Actualizar alumno")
    print("   DELETE /students/{id}        - Eliminar alumno")
    print("   GET    /enrollments          - Ver inscripciones")
    print("   POST   /enrollments          - Inscribir alumno en curso")
    print("   DELETE /enrollments          - Eliminar inscripción")
    print("="*50 + "\n")
    
    app.run(debug=True, port=8000, host='0.0.0.0')
