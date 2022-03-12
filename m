From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] vscode-extensions: update installed extensions
Date: Sat, 12 Mar 2022 21:16:43 +0000
Message-ID: <163634.rc825351841@nixpkgs.nixlore.dev>
In-Reply-To: <163634.patch.0d53894a8f2c@nixpkgs.nixlore.dev>
References: <163634@nixpkgs.nixlore.dev> <163634.patch.0d53894a8f2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163634#discussion_r825351841
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -1590,8 +1590,8 @@ let
>          mktplcRef = {
>            name = "java";
>            publisher = "redhat";
> -          version = "1.3.0";
> -          sha256 = "sha256-Y5hP/Rq9BsFwbCRQWOfiLHKoYkKBpZx8blg9o74obfk=";
> +          version = "1.4.0";
> +          sha256 = "sha256-9q3ilNukx3sQ6Fr1LhuQdjHHS251SDoHxC33w+qrfAI=";

```suggestion
          sha256 = "0fzdkwjs79marnj2rzw207s5isgibgw8jrkdqs666w99q65nzjij";
```
