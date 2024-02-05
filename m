From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodePackages: follow up track/clean/fix broken packages after switch to 12.x and 14.x in #89184
Date: Mon, 05 Feb 2024 14:37:18 +0000
Message-ID: <89205.c1927148219@nixpkgs.nixlore.dev>
In-Reply-To: <89205@nixpkgs.nixlore.dev>
References: <89205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89205#issuecomment-1927148219
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken packages should be moved to buildNpmPackage and fixed there. see #229475
