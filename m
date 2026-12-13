From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencolorio: fix i686 build
Date: Sun, 13 Dec 2026 01:24:45 +0000
Message-ID: <536904.rc4901655149@nixpkgs.nixlore.dev>
In-Reply-To: <536904.patch.60d2b77df53a@nixpkgs.nixlore.dev>
References: <536904@nixpkgs.nixlore.dev> <536904.patch.60d2b77df53a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536904#discussion_r4901655149
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencolorio/package.nix b/pkgs/by-name/op/opencolorio/package.nix

```suggestion
  fetchFromGitHub,
  fetchpatch2,
```
