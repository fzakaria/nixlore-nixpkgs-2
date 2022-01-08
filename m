From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Markdown blockquotes does not work in documentation
Date: Sat, 08 Jan 2022 23:56:42 +0000
Message-ID: <154072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154072
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. add something with quotes to the docs like
```
> This
> is a
> Test
```
2. build docs like described in https://nixos.org/manual/nixpkgs/stable/#chap-contributing
3. see broken result

![Screenshot from 2022-01-09 00-53-41](https://user-images.githubusercontent.com/91113/148663893-b0fd6ed4-6b95-4121-8126-e8f4f80f8ba9.png)

### Expected behavior
Full support of Markdown (CommonMark)

https://spec.commonmark.org/0.30/#block-quotes

### Additional context
I used code block as workaround.

### Notify maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/154072
