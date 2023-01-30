From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cmocka: enable tests and set broken for static
Date: Mon, 30 Jan 2023 19:03:57 +0000
Message-ID: <213625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213625
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cmocka
  - enable tests
  - set broken for static
  - add static flag (according to upstream's `DefineOptions.cmake`)
  - cleanup

Note: Static solution will be tracked at issue #213623

---
GitHub: https://github.com/NixOS/nixpkgs/pull/213625
base-commit: 106af1cb72e38d0ea21a3e60dee36fa2cb1288f1
