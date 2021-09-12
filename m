From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quich: 3.1.0 -> 4.0.0
Date: Sun, 12 Sep 2021 12:33:57 +0000
Message-ID: <134487.c917627705@nixpkgs.nixlore.dev>
In-Reply-To: <134487@nixpkgs.nixlore.dev>
References: <134487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134487#issuecomment-917627705
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes look good.

---

v4.0.0 (2021-07-07)

- Changed: REPL functionality.
- Fixed: Operations validation.

v3.2.1 (2021-04-21)

- Fixed: Bug in lexer related with signed numbers.
- Fixed: Segmentation fault in operations with an invalid number of opening/closing parentheses.

v3.2.0 (2021-04-20)

- Added: Warning message for wrong number of parenthesis.

v3.1.1 (2021-04-20)

- Fixed: Memory leaks.

---

Builds, basic functionality works, displays correct version, LGTM.

https://user-images.githubusercontent.com/20080233/132987741-ac6bc733-8ad7-44ed-894c-6d8c7a5f4a60.png
