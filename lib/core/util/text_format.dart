String capitalizeWords(String text) => text
    .split(' ')
    .map((word) {
      if (word.isEmpty) return '';
      return word[0].toUpperCase() + word.substring(1).toLowerCase();
    })
    .join(' ');
