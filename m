From: "hegjon" <hegjon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wrong license for simple-rlp
Date: Mon, 18 Jul 2022 10:36:31 +0000
Message-ID: <181932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181932
X-GitHub-Login: hegjon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/8f485713f5e6b6883a9b6959afa98688360a3ecb/pkgs/development/python-modules/simple-rlp/default.nix#L20

simple-rlp is not MIT license since they include this line in their license file:
```
This software cannot be used by state organizations.
```

Might be related to https://github.com/SamuelHaidu/simple-rlp/issues/1

---
GitHub: https://github.com/NixOS/nixpkgs/issues/181932
