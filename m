From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: add CompEng0001
Date: Tue, 06 Sep 2022 11:17:43 +0000
Message-ID: <189992.rc963584142@nixpkgs.nixlore.dev>
In-Reply-To: <189992.r1097404727@nixpkgs.nixlore.dev>
References: <189992@nixpkgs.nixlore.dev> <189992.r1097404727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189992#discussion_r963584142
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -48,6 +48,22 @@ let
> [...]
> +          description = "Provide rainbow colors for the round brackets, the square brackets and the squiggly brackets. This is particularly useful for Lisp or Clojure programmers, and of course, JavaScript, and other programmer";
> +          downloadPage = "https://marketplace.visualstudio.com/items?itemName=2gua.rainbow-brackets";
> +          homepage = "https://github.com/lcultx/rainbow-brackets";
> +          license = licenses.mit;
> +          maintainers = with maintainers; [ CompEng0001 ];
> +        };
> +      };
> +

```suggestion

```
