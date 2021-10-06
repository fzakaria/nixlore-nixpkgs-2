From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libredirect: missing 'mkdir' handling
Date: Wed, 06 Oct 2021 08:56:54 +0000
Message-ID: <140735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140735
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
If a program uses mkdir then the path will not be rewritten.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/140735
