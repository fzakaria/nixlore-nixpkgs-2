From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-extensions.vadimcn.vscode-lldb: 1.9.1 -> 1.9.2
Date: Thu, 15 Jun 2023 22:47:44 +0000
Message-ID: <236915.rc1231605126@nixpkgs.nixlore.dev>
In-Reply-To: <236915.patch.9856aded3aea@nixpkgs.nixlore.dev>
References: <236915@nixpkgs.nixlore.dev> <236915.patch.9856aded3aea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236915#discussion_r1231605126
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/default.nix b/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/default.nix
> @@ -15,7 +15,7 @@ let
>      owner = "vadimcn";
>      repo = "vscode-lldb";
>      rev = "v${version}";
> -    sha256 = "sha256-DqxdZtSW8TZaOFGXOZQ7a4tmgRj6iAWDppCNomdfVxY=";
> +    sha256 = "6QmYRlSv8jY3OE3RcYuZt+c3z6GhFc8ESETVfCfF5RI=";

```suggestion
    hash = "sha256-6QmYRlSv8jY3OE3RcYuZt+c3z6GhFc8ESETVfCfF5RI=";
```
