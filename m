From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] owncast: 0.0.8 -> 0.0.9
Date: Wed, 29 Sep 2021 09:16:40 +0000
Message-ID: <139862.rc718316680@nixpkgs.nixlore.dev>
In-Reply-To: <139862.patch.9d2621f098f2@nixpkgs.nixlore.dev>
References: <139862@nixpkgs.nixlore.dev> <139862.patch.9d2621f098f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139862#discussion_r718316680
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/owncast/default.nix b/pkgs/servers/owncast/default.nix
> @@ -3,16 +3,16 @@
>  buildGoModule rec {
>  
>    pname = "owncast";

```suggestion
buildGoModule rec {
  pname = "owncast";
```
