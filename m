From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] smb3-foundry: init at 1.2
Date: Mon, 17 Jul 2023 21:36:30 +0000
Message-ID: <244023.rc1265927264@nixpkgs.nixlore.dev>
In-Reply-To: <244023.rc1265893802@nixpkgs.nixlore.dev>
References: <244023@nixpkgs.nixlore.dev> <244023.rc1265893802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244023#discussion_r1265927264
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/smb3-foundry/fix-relative-dirs.patch b/pkgs/applications/misc/smb3-foundry/fix-relative-dirs.patch
> @@ -0,0 +1,34 @@
> +diff --git a/foundry/gui/WarningList.py b/foundry/gui/WarningList.py

Okay, I see that the repo is quite active, so I'll wait out the PR being merged, and then use fetchpatch
