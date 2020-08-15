From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [r20.03] pythonPackages.asyncpg: add patch for CVE-2020-17446
Date: Sat, 15 Aug 2020 18:32:30 +0000
Message-ID: <95518.c674433269@nixpkgs.nixlore.dev>
In-Reply-To: <95518@nixpkgs.nixlore.dev>
References: <95518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95518#issuecomment-674433269
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg eval build python37Packages.asyncpg python38Packages.asyncpg python38Packages.orm python37Packages.fastapi python37Packages.starlette
