From: "djahandarie" <djahandarie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fcitx5-mozc: add support for mozc UT
Date: Tue, 19 Oct 2021 20:20:15 +0000
Message-ID: <142250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142250
X-GitHub-Login: djahandarie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default mozc dictionary for Japanese leaves quite a bit to be desired in terms of completion suggestions.

[Mozc UT](http://linuxplayers.g1.xrea.com/mozc-ut.html), adds "over 1,000,000 entries to Mozc", by means of including more dictionaries than what is in the current NixOS install script.

https://osdn.net/users/utuhiro/pf/utuhiro/dl/mozcdic-ut-20211009.tar.bz2 is a direct link to the dictionary (which is located at `./mozcdic-ut-20211009/mozcdic-ut-20211009.txt` in the tar).

@berberman

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142250
