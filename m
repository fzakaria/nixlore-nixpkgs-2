From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osu-lazer: 2020.714.0 -> 2020.725.0
Date: Sun, 26 Jul 2020 00:27:04 +0000
Message-ID: <93726.c663920363@nixpkgs.nixlore.dev>
In-Reply-To: <93726@nixpkgs.nixlore.dev>
References: <93726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93726#issuecomment-663920363
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm seems @r-ryantm is failing due to it not having an up to date nixpkgs to edit?

```
2020-07-25T16:55:07 osu-lazer 2020.714.0 -> 2020.717.0 https://repology.org/metapackage/osu-lazer/versions
2020-07-25T16:55:20 FAIL /var/cache/nixpkgs-update/nixpkgs/pkgs/games/osu-lazer/default.nix: openFile: does not exist (No such file or directory)
2020-07-25T16:55:21 osu-lazer 2020.714.0 -> 2020.717 https://repology.org/metapackage/osu-lazer/versions
2020-07-25T16:55:34 FAIL /var/cache/nixpkgs-update/nixpkgs/pkgs/games/osu-lazer/default.nix: openFile: does not exist (No such file or directory)
```
