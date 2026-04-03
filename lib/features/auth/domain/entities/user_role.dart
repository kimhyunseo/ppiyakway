enum UserRole {
  parent,
  child;

  String get name {
    switch (this) {
      case UserRole.parent:
        return '부모님';
      case UserRole.child:
        return '자가용'; // '자녀' 또는 '아이' 등으로 표현 가능 (앱 컨셉에 따라)
    }
  }

  static UserRole? fromString(String? value) {
    if (value == 'parent') return UserRole.parent;
    if (value == 'child') return UserRole.child;
    return null;
  }

  @override
  String toString() => this == UserRole.parent ? 'parent' : 'child';
}
