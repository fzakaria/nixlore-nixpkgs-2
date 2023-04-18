From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webcord-vencord: init at 4.1.1
Date: Tue, 18 Apr 2023 01:54:17 +0000
Message-ID: <226343.rc1169410663@nixpkgs.nixlore.dev>
In-Reply-To: <226343.patch.75d51afa426c@nixpkgs.nixlore.dev>
References: <226343@nixpkgs.nixlore.dev> <226343.patch.75d51afa426c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226343#discussion_r1169410663
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/vencord-web-extension/default.nix b/pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/vencord-web-extension/default.nix
> @@ -0,0 +1,44 @@
> +{ buildNpmPackage
> +, fetchFromGitHub
> +, lib
> +, substituteAll
> +,

```suggestion
```
