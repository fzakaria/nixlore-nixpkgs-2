From: "Icy-Thought" <Icy-Thought@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-icon-theme: init at 2022-02-28
Date: Mon, 29 Aug 2022 20:44:10 +0000
Message-ID: <188852.rc957778835@nixpkgs.nixlore.dev>
In-Reply-To: <188852.rc957747879@nixpkgs.nixlore.dev>
References: <188852@nixpkgs.nixlore.dev> <188852.rc957747879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188852#discussion_r957778835
X-GitHub-Login: Icy-Thought
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/fluent-icon-theme/default.nix b/pkgs/data/icons/fluent-icon-theme/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +  "red"
> +  "yellow"
> +  "teal"
> +  "all"
> +]
> +  colorVariant
> +  stdenvNoCC.mkDerivation
> +rec {

I guess manual formatting it is for now.
