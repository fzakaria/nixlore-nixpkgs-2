From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: allow fetching dependencies at compile time
Date: Tue, 04 Oct 2022 07:02:03 +0000
Message-ID: <162548.rc986499773@nixpkgs.nixlore.dev>
In-Reply-To: <162548.patch.bfe6e8baa318@nixpkgs.nixlore.dev>
References: <162548@nixpkgs.nixlore.dev> <162548.patch.bfe6e8baa318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162548#discussion_r986499773
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/dotnet.section.md b/doc/languages-frameworks/dotnet.section.md
> @@ -2,7 +2,7 @@
>  
>  ## Local Development Workflow {#local-development-workflow}
>  
> -For local development, it's recommended to use nix-shell to create a dotnet environment:
> +For local development, its recommended to use nix-shell to create a dotnet environment:

```suggestion
For local development, it's recommended to use `nix-shell` to create a dotnet environment:
```
