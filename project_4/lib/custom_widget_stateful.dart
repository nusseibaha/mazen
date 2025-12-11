import 'package:flutter/material.dart';

class LikeButton extends StatefulWidget {
  final bool initialIsLiked;

  const LikeButton({super.key, this.initialIsLiked = false});

  @override
  State<LikeButton> createState() => _LikeButtonState();
}

class _LikeButtonState extends State<LikeButton> {
  late bool _isLiked;

  @override
  void initState() {
    super.initState();
    _isLiked = widget.initialIsLiked;
  }

  void _toggleLike() {
    setState(() {
      _isLiked = !_isLiked;
    });
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(
        _isLiked ? Icons.favorite : Icons.favorite_border,
        color: _isLiked ? Colors.red : Colors.grey,
      ),
      onPressed: _toggleLike,
    );
  }
}

class CustomStatefulDemo extends StatelessWidget {
  const CustomStatefulDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Posts')),
      body: ListView(
        children: const [
          ListTile(
            title: Text('Post 1'),
            trailing: LikeButton(),
          ),
          ListTile(
            title: Text('Post 2'),
            trailing: LikeButton(initialIsLiked: true),
          ),
          ListTile(
            title: Text('Post 3'),
            trailing: LikeButton(),
          ),
        ],
      ),
    );
  }
}
