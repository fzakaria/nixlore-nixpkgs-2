From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx5-mozc: add support for mozc UT
Date: Thu, 21 Oct 2021 13:19:34 +0000
Message-ID: <142250.c948609885@nixpkgs.nixlore.dev>
In-Reply-To: <142250@nixpkgs.nixlore.dev>
References: <142250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142250#issuecomment-948609885
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can take a look at [OSDN PKGBUILD](https://osdn.net/downloads/users/36/36879/fcitx5-mozc-ut-bazel-20211009.PKGBUILD/) add a fcitx5 plugin named `fcitx5-mozc-ut`.

According to the PKGBUILD file, fcitx5-mozc-ut may be conflicted with fcitx5-mozc. Therefore, a new plugin may be better.
