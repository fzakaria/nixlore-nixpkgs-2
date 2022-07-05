From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/61] go,goBuildModules: bump default go version to 1.18
Date: Tue, 05 Jul 2022 15:34:54 +0000
Message-ID: <179622.c1175200721@nixpkgs.nixlore.dev>
In-Reply-To: <179622@nixpkgs.nixlore.dev>
References: <179622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179622#issuecomment-1175200721
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed all vendor hashes. I didn't double check every one but I assume some of them where already broken in master but they are in total not enough to be a generic issue of the 1.18 update.

I also missed a message in the darwin matix channel. Someone is probably proposing two PRs in the next days.
