From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages not deterministic
Date: Sun, 19 Dec 2021 17:21:57 +0000
Message-ID: <151347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151347
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

In the [GNOME ISO r13y report](https://r13y.com/iso_gnome/index.html) you can see a ton of haskellPackages that are not deterministic.

Judging by [this](https://r13y.com/iso_gnome/diff/1f1b657ccb977b5f8a4e1178cbbb7dfdf01d9ab5ff6f930de4dd0449d7b538bf-cfb7e0739a0812cdd560b8c849354f9c6737e9be0cb42c520ec922a48723fc1d.html), it looks like label names are somehow a bit random sometimes?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/151347
