import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:list_films_v2/models/movie_model.dart';

class MovieEditScreen extends StatefulWidget {
  final Movie? movie;
  const MovieEditScreen({super.key, this.movie});

  @override
  State<MovieEditScreen> createState() => _MovieEditScreenState();
}

class _MovieEditScreenState extends State<MovieEditScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _directorController;
  late final TextEditingController _yearController;
  late final TextEditingController _genreController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _ratingController;
  File? _imageFile;

  @override
  void initState() {
    super.initState();
    _initControllers();
  }

  void _initControllers() {
    final movie = widget.movie;
    _titleController = TextEditingController(text: movie?.title ?? '');
    _directorController = TextEditingController(text: movie?.director ?? '');
    _yearController = TextEditingController(text: movie?.year.toString() ?? '');
    _genreController = TextEditingController(text: movie?.genre ?? '');
    _descriptionController = TextEditingController(
      text: movie?.description ?? '',
    );
    _ratingController = TextEditingController(
      text: movie?.rating?.toString() ?? '',
    );
    _imageFile = movie?.imagePath != null ? File(movie!.imagePath!) : null;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _directorController.dispose();
    _yearController.dispose();
    _genreController.dispose();
    _descriptionController.dispose();
    _ratingController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final pickedFile = await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );
    if (pickedFile != null) {
      setState(() => _imageFile = File(pickedFile.path));
    }
  }

  void _saveMovie() {
    if (_formKey.currentState!.validate()) {
      final movie = Movie(
        id: widget.movie?.id,
        title: _titleController.text,
        director: _directorController.text,
        year: int.parse(_yearController.text),
        genre: _genreController.text,
        description: _descriptionController.text,
        rating:
            _ratingController.text.isEmpty
                ? null
                : double.parse(_ratingController.text),
        imagePath: _imageFile?.path,
        position: widget.movie?.position ?? 0,
      );
      Navigator.pop(context, movie);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.movie == null ? 'Добавить фильм' : 'Редактировать фильм',
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _buildImagePicker(),
              const SizedBox(height: 20),
              _buildTitleField(),
              const SizedBox(height: 16),
              _buildDirectorField(),
              const SizedBox(height: 16),
              _buildYearField(),
              const SizedBox(height: 16),
              _buildGenreField(),
              const SizedBox(height: 16),
              _buildRatingField(),
              const SizedBox(height: 16),
              _buildDescriptionField(),
              const SizedBox(height: 24),
              _buildActionButtons(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildImagePicker() {
    return GestureDetector(
      onTap: _pickImage,
      child: CircleAvatar(
        radius: 60,
        backgroundImage: _imageFile != null ? FileImage(_imageFile!) : null,
        child:
            _imageFile == null
                ? const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.add_a_photo, size: 30),
                    Text('Добавить постер', textAlign: TextAlign.center),
                  ],
                )
                : null,
      ),
    );
  }

  Widget _buildTitleField() {
    return TextFormField(
      controller: _titleController,
      decoration: const InputDecoration(
        labelText: 'Название*',
        border: OutlineInputBorder(),
      ),
      validator:
          (value) => value?.isEmpty ?? true ? 'Введите название фильма' : null,
    );
  }

  Widget _buildDirectorField() {
    return TextFormField(
      controller: _directorController,
      decoration: const InputDecoration(
        labelText: 'Режиссер*',
        border: OutlineInputBorder(),
      ),
      validator: (value) => value?.isEmpty ?? true ? 'Введите режиссера' : null,
    );
  }

  Widget _buildYearField() {
    return TextFormField(
      controller: _yearController,
      decoration: const InputDecoration(
        labelText: 'Год выпуска*',
        border: OutlineInputBorder(),
      ),
      keyboardType: TextInputType.number,
      validator: (value) {
        if (value?.isEmpty ?? true) return 'Введите год выпуска';
        final year = int.tryParse(value!);
        if (year == null || year < 1888 || year > DateTime.now().year + 5) {
          return 'Введите корректный год (1888-${DateTime.now().year + 5})';
        }
        return null;
      },
    );
  }

  Widget _buildGenreField() {
    return TextFormField(
      controller: _genreController,
      decoration: const InputDecoration(
        labelText: 'Жанр*',
        border: OutlineInputBorder(),
      ),
      validator: (value) => value?.isEmpty ?? true ? 'Введите жанр' : null,
    );
  }

  Widget _buildRatingField() {
    return TextFormField(
      controller: _ratingController,
      decoration: const InputDecoration(
        labelText: 'Рейтинг (0-10)',
        border: OutlineInputBorder(),
      ),
      keyboardType: TextInputType.number,
      validator: (value) {
        if (value != null && value.isNotEmpty) {
          final rating = double.tryParse(value);
          if (rating == null || rating < 0 || rating > 10) {
            return 'Рейтинг должен быть от 0 до 10';
          }
        }
        return null;
      },
    );
  }

  Widget _buildDescriptionField() {
    return TextFormField(
      controller: _descriptionController,
      decoration: const InputDecoration(
        labelText: 'Описание',
        border: OutlineInputBorder(),
        alignLabelWithHint: true,
      ),
      maxLines: 3,
    );
  }

  Widget _buildActionButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        ElevatedButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Отмена'),
        ),
        ElevatedButton(onPressed: _saveMovie, child: const Text('Сохранить')),
      ],
    );
  }
}
