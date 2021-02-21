From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5-rime: 5.0.3 -> 5.0.4
Date: Sun, 21 Feb 2021 14:41:13 +0000
Message-ID: <113907.c782868739@nixpkgs.nixlore.dev>
In-Reply-To: <113907@nixpkgs.nixlore.dev>
References: <113907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113907#issuecomment-782868739
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113907` at 5f24a13c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- fcitx5-rime <https://gist.github.com/ffce82ba17b80e95c3d4f4331d35aaef>

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchurl`.
Near pkgs/tools/inputmethods/fcitx5/fcitx5-rime.nix:2:3:
```
  |
2 | , fetchurl
  |   ^
```
