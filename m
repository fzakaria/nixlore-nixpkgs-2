From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maintainers/teams: add zig team
Date: Thu, 10 Aug 2023 02:04:25 +0000
Message-ID: <248252.rc1289445754@nixpkgs.nixlore.dev>
In-Reply-To: <248252.rc1289443992@nixpkgs.nixlore.dev>
References: <248252@nixpkgs.nixlore.dev> <248252.rc1289443992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248252#discussion_r1289445754
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -891,4 +891,13 @@ with lib.maintainers; {
>      shortName = "Xfce";
>      enableFeatureFreezePing = true;
>    };
> +
> +  zig = {
> +    members = [
> +      figsoda

Do you want to be added to `CODEOWNERS` as well?
