From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mimic: 1.2.0.2 -> 1.3.0.1
Date: Tue, 28 Sep 2021 22:14:34 +0000
Message-ID: <137816.rc718004517@nixpkgs.nixlore.dev>
In-Reply-To: <137816.rc717990281@nixpkgs.nixlore.dev>
References: <137816@nixpkgs.nixlore.dev> <137816.rc717990281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137816#discussion_r718004517
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mimic/default.nix b/pkgs/applications/audio/mimic/default.nix
> @@ -1,29 +1,37 @@
> [...]
>    pname = "mimic";
> -  version = "1.2.0.2";
> +  version = "1.3.0.1";
>  
>    src = fetchFromGitHub {
>      rev = version;
> -    repo = "mimic";
> +    repo = "mimic1";

https://github.com/MycroftAI/mimic1/ works for me.
