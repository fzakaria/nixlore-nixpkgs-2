From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nimPackages cross-compilation fix
Date: Thu, 26 May 2022 20:17:50 +0000
Message-ID: <174601.c1138980053@nixpkgs.nixlore.dev>
In-Reply-To: <174601@nixpkgs.nixlore.dev>
References: <174601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174601#issuecomment-1138980053
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also not sure if this is how it works, but I've tested cross-compiling x86_64-linux -> aarch64-linux and x86_64-linux -> x86_64-genode.

It would be nice if there was an automatic cross-compile test I could add something to.
