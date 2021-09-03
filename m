From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.arcticicestudio.nord-visual-studio-code: init at 0.18.0
Date: Fri, 03 Sep 2021 12:23:53 +0000
Message-ID: <136577.rc701848106@nixpkgs.nixlore.dev>
In-Reply-To: <136577.patch.b7679ce2f90b@nixpkgs.nixlore.dev>
References: <136577@nixpkgs.nixlore.dev> <136577.patch.b7679ce2f90b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136577#discussion_r701848106
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
> @@ -129,6 +129,23 @@ let
> [...]
> +          downloadPage =
> +            "https://marketplace.visualstudio.com/items?itemName=arcticicestudio.nord-visual-studio-code";
> +          homepage = "https://github.com/arcticicestudio/nord-visual-studio-code";
> +          license = licenses.mit;
> +          maintainers = with maintainers; [ imgabe ];
> +        };
> +      };
> +

```suggestion

```
