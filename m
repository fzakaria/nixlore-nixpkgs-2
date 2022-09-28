From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.jebbs.plantuml: init at 2.17.4
Date: Wed, 28 Sep 2022 20:21:36 +0000
Message-ID: <192253.rc982827415@nixpkgs.nixlore.dev>
In-Reply-To: <192253.rc976593717@nixpkgs.nixlore.dev>
References: <192253@nixpkgs.nixlore.dev> <192253.rc976593717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192253#discussion_r982827415
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -17,6 +17,7 @@
>  , clojure-lsp
>  , alejandra
>  , millet
> +, plantuml

As it's been a while and no answer.
I think this package should be in it's own directory (`jebbs.plantuml`). Because of `plantuml`.
