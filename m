From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] nixos/manual: remove md-to-db.sh
Date: Wed, 08 Feb 2023 16:11:29 +0000
Message-ID: <215324.rc1100365683@nixpkgs.nixlore.dev>
In-Reply-To: <215324.rc1100336979@nixpkgs.nixlore.dev>
References: <215324@nixpkgs.nixlore.dev> <215324.rc1100336979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215324#discussion_r1100365683
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -127,16 +127,6 @@ Anything that does not cause user or downstream dependency regressions can be ba
>  - Services which require a client to be up-to-date regardless. (E.g. `spotify`, `steam`, or `discord`)
>  - Security critical applications (E.g. `firefox`)
>  
> -## Generating 23.05 Release Notes

restored the section with a comment about its title and simplified instructions. this PR is going to cause so many merge conflicts
