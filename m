From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Create a .NET maintainers team
Date: Mon, 26 Jun 2023 15:19:27 +0000
Message-ID: <239360.rc1242365359@nixpkgs.nixlore.dev>
In-Reply-To: <239360.patch.a36883ddfeb2@nixpkgs.nixlore.dev>
References: <239360@nixpkgs.nixlore.dev> <239360.patch.a36883ddfeb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239360#discussion_r1242365359
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/dotnet.section.md b/doc/languages-frameworks/dotnet.section.md
> @@ -154,6 +154,8 @@ in buildDotnetModule rec {
>  }
>  ```
>  
> +When packaging a new .NET application in nixpkgs, you can tag the `NixOS/dotnet` team for help and code review.

```suggestion
When packaging a new .NET application in nixpkgs, you can tag the [`@NixOS/dotnet`](https://github.com/orgs/nixos/teams/dotnet) team for help and code review.
```

Merge only once the team exists.
