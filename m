From: "devins2518" <devins2518@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kile-wl: unstable-2021-04-22 -> unstable-2021-06-01
Date: Tue, 01 Jun 2021 10:46:22 +0000
Message-ID: <125196.rc642990816@nixpkgs.nixlore.dev>
In-Reply-To: <125196.rc642985587@nixpkgs.nixlore.dev>
References: <125196@nixpkgs.nixlore.dev> <125196.rc642985587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125196#discussion_r642990816
X-GitHub-Login: devins2518
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kile-wl/default.nix b/pkgs/applications/misc/kile-wl/default.nix
> @@ -2,19 +2,19 @@
> [...]
>    src = fetchFromGitLab {
>      owner = "snakedye";
>      repo = "kile";
> -    rev = "b97b9f1e5b33862b33918efaf23fd1c0c5d7058a";
> -    sha256 = "sha256-97qJd3o8nJt8IX5tyGWtAmJsIv5Gcw1xoBFwxAqk7I8=";
> +    rev = "5d8dcbdb908e1f8bdc37a731c6e1c5d8c2ace3ba";
> +    sha256 = "sha256-f3S91Ui6SKcbkmlHqqjlx4M/Te+2no75W3eAVKd769s=";
>    };

I've added that but nothing else is showing up in result/. Do I need to add a post install hook or something?
