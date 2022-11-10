From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wgpu-utils: 0.10.0 -> 0.14.1
Date: Thu, 10 Nov 2022 15:24:36 +0000
Message-ID: <200346.c1310457094@nixpkgs.nixlore.dev>
In-Reply-To: <200346@nixpkgs.nixlore.dev>
References: <200346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200346#issuecomment-1310457094
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason for having a separate tag was, that `master` lacked a lockfile back then. But they seem to have reintroduced it. I'd say no reason to use the separate tag anymore (as long as it compiles), thanks!
