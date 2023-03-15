From: "robbevp" <robbevp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.dbaeumer.vscode-eslint: 2.2.6 -> 2.4.0
Date: Wed, 15 Mar 2023 13:38:43 +0000
Message-ID: <221316.c1470028358@nixpkgs.nixlore.dev>
In-Reply-To: <221316@nixpkgs.nixlore.dev>
References: <221316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221316#issuecomment-1470028358
X-GitHub-Login: robbevp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As of today, all versions after 2.2.6 are pre-releases (https://marketplace.visualstudio.com/items/dbaeumer.vscode-eslint/changelog).
> 
> I am not sure we should replace a stable release with a pre-release.

Ah, I had understood the 2.4.0 version to be a stable release (with everything in 2.3.x being pre-release).

EDIT:

From the [readme](https://marketplace.visualstudio.com/items?itemName=dbaeumer.vscode-eslint):
> From version 2.2.3 on forward odd major, minor or patch version numbers indicate an insider or pre-release. So versions 2.2.3, 2.2.5, 2.3.1 and 3.0.0 will all be pre-release versions. 2.2.10, 2.4.10 and 4.0.0 will all be regular release versions.

According to that logic, 2.4.0 should be a regular release, no?
