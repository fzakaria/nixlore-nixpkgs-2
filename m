From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libucl: init at 0.8.1
Date: Sun, 07 Jun 2020 09:58:08 +0000
Message-ID: <89408.rc436345889@nixpkgs.nixlore.dev>
In-Reply-To: <89408.rc436329322@nixpkgs.nixlore.dev>
References: <89408@nixpkgs.nixlore.dev> <89408.rc436329322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89408#discussion_r436345889
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libucl/default.nix b/pkgs/development/libraries/libucl/default.nix
> @@ -0,0 +1,57 @@
> +{ stdenv
> +, fetchFromGitHub
> +, pkgconfig

At the moment mostly by following nixpkgs pull requests. I am working on a tool and a docs that will point out common style issues so hopefully it will be easier in the future.
