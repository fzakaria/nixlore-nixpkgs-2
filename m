From: "forgondolin" <forgondolin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubo-migrator: add migration from 12 to 13
Date: Tue, 07 Feb 2023 16:17:30 +0000
Message-ID: <209304.rc1098886136@nixpkgs.nixlore.dev>
In-Reply-To: <209304.rc1086548630@nixpkgs.nixlore.dev>
References: <209304@nixpkgs.nixlore.dev> <209304.rc1086548630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209304#discussion_r1098886136
X-GitHub-Login: forgondolin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/kubo-migrator/all-migrations.nix b/pkgs/applications/networking/kubo-migrator/all-migrations.nix
> @@ -23,8 +23,9 @@ let
>    };

@milahu , what do you suggest to prevent the wasting of disk space? maybe I can try to help
