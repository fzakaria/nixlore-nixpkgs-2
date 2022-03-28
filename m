From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shards: 0.16 -> 0.17
Date: Mon, 28 Mar 2022 12:03:26 +0000
Message-ID: <166069.rc836352731@nixpkgs.nixlore.dev>
In-Reply-To: <166069.patch.ad69f6bcce64@nixpkgs.nixlore.dev>
References: <166069@nixpkgs.nixlore.dev> <166069.patch.ad69f6bcce64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166069#discussion_r836352731
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/shards/default.nix b/pkgs/development/tools/build-managers/shards/default.nix
> @@ -39,13 +39,13 @@ rec {
>  
>    shards_0_15 = generic {

Do we need 0.15 at all?
