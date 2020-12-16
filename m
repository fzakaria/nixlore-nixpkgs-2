From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.git-when-merged: init at 1.2.0
Date: Wed, 16 Dec 2020 16:28:29 +0000
Message-ID: <107012.rc544440620@nixpkgs.nixlore.dev>
In-Reply-To: <107012.rc544353295@nixpkgs.nixlore.dev>
References: <107012@nixpkgs.nixlore.dev> <107012.rc544353295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107012#discussion_r544440620
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-when-merged/default.nix b/pkgs/applications/version-management/git-and-tools/git-when-merged/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +      In such a workflow, the first-parent history of master consists
> +      mainly of merges of feature branches into the mainline. git
> +      when-merged can be used to ask, "When (and why) was commit C
> +      merged into the current branch?"
> +    '';
> +    homepage = "https://github.com/mhagger/git-when-merged";
> +    license = licenses.gpl2Only;

done
