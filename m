From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: prefer verbose output when NIX_DEBUG set
Date: Wed, 25 May 2022 19:00:01 +0000
Message-ID: <174557.c1137731977@nixpkgs.nixlore.dev>
In-Reply-To: <174557@nixpkgs.nixlore.dev>
References: <174557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174557#issuecomment-1137731977
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The -v flag causes vendor to print the names of vendored modules and packages
> to standard error.

Doesn't this also spam the build log with lots of useless lines?
