From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] osh-tool: init at 0.2.0
Date: Sat, 22 Oct 2022 03:55:24 +0000
Message-ID: <197076.rc1002323252@nixpkgs.nixlore.dev>
In-Reply-To: <197076.patch.324db8c9dec4@nixpkgs.nixlore.dev>
References: <197076@nixpkgs.nixlore.dev> <197076.patch.324db8c9dec4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197076#discussion_r1002323252
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/nim-packages/shell/default.nix b/pkgs/development/nim-packages/shell/default.nix
> @@ -0,0 +1,7 @@
> +{fetchFromGitHub}:
> +fetchFromGitHub {

```suggestion
{fetchFromGitHub}:

fetchFromGitHub {
```
