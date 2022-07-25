From: "zibertszn" <zibertszn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Using `cargo build` returns linker cc not found
Date: Mon, 25 Jul 2022 12:41:42 +0000
Message-ID: <182812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182812
X-GitHub-Login: zibertszn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
```Compiling serde v1.0.140
error: linker `cc` not found
  |
  = note: No such file or directory (os error 2)
```
### Expected behavior
when i compling any rust project it give me error "linker cc not found"

### Screenshots
![image](https://user-images.githubusercontent.com/72556979/180779585-54985692-2224-4ea8-a163-3f5aa5403536.png)

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata

---
GitHub: https://github.com/NixOS/nixpkgs/issues/182812
