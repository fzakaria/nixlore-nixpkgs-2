From: "solardiz" <solardiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcb: init at 1.2
Date: Sun, 04 Dec 2022 22:05:22 +0000
Message-ID: <203916.rc1039037478@nixpkgs.nixlore.dev>
In-Reply-To: <203916.rc1038979300@nixpkgs.nixlore.dev>
References: <203916@nixpkgs.nixlore.dev> <203916.rc1038979300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203916#discussion_r1039037478
X-GitHub-Login: solardiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/tcb/fix-makefiles.patch b/pkgs/tools/security/tcb/fix-makefiles.patch
> @@ -0,0 +1,54 @@
> +diff --git a/Make.defs b/Make.defs

> @solardiz is it possible to add some of the changes in the patch to upstream? Or add build support to NixOS?

Maybe, I doubt we'd review/discuss/revise them sufficiently for inclusion upstream `tcb` soon. They look questionable to me. Thanks for suggesting this, though! CC: @ldv-alt @besser82
