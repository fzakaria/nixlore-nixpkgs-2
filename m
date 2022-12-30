From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Encourage :+1:'s for prioritisation
Date: Fri, 30 Dec 2022 17:44:56 +0000
Message-ID: <203969.rc1059476458@nixpkgs.nixlore.dev>
In-Reply-To: <203969.rc1037761779@nixpkgs.nixlore.dev>
References: <203969@nixpkgs.nixlore.dev> <203969.rc1037761779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203969#discussion_r1059476458
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/bug_report.md b/.github/ISSUE_TEMPLATE/bug_report.md
> @@ -38,3 +38,7 @@ Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
>  [user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
>  output here
>  ```
> +
> +### Priorities

Also this should be in a comment and not show up in the actual posted issue (like with the PR template).
