import 'story.dart';

class StoryBrain {
  int _storyNumber = 0;

  final List<Story> _storyData = [
    Story(
      storyTitle: 'Bạn đang lái xe trong đêm tối và xe bị hỏng giữa đường.',
      choice1: 'Gọi điện cầu cứu',
      choice2: 'Tự sửa xe',
    ),
    Story(
      storyTitle: 'Một người lạ xuất hiện và đề nghị giúp bạn.',
      choice1: 'Đồng ý',
      choice2: 'Từ chối',
    ),
    Story(
      storyTitle: 'Bạn đã an toàn về nhà. Kết thúc!',
      choice1: 'Chơi lại',
      choice2: '',
    ),
  ];

  String getStory() => _storyData[_storyNumber].storyTitle;
  String getChoice1() => _storyData[_storyNumber].choice1;
  String getChoice2() => _storyData[_storyNumber].choice2;

  void nextStory(int choiceNumber) {
    if (_storyNumber == 0) {
      _storyNumber = choiceNumber == 1 ? 1 : 2;
    } else {
      restart();
    }
  }

  void restart() {
    _storyNumber = 0;
  }

  bool buttonShouldBeVisible() {
    return _storyData[_storyNumber].choice2.isNotEmpty;
  }
}
