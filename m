From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unrar-wrapper: init at 1.0.0
Date: Tue, 09 Nov 2021 18:11:37 +0000
Message-ID: <145229.c964406920@nixpkgs.nixlore.dev>
In-Reply-To: <145229@nixpkgs.nixlore.dev>
References: <145229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145229#issuecomment-964406920
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
mv pkgs/tools/archivers/unrar-wrapper foo
mkdir -p pkgs/tools/archivers/unrar-wrapper
mv foo pkgs/tools/archivers/unrar-wrapper/default.nix
```
