From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rustc broken on musl
Date: Fri, 01 Jul 2022 10:23:54 +0000
Message-ID: <179242.c1172193309@nixpkgs.nixlore.dev>
In-Reply-To: <179242@nixpkgs.nixlore.dev>
References: <179242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179242#issuecomment-1172193309
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Not easily AIUI — it's been [tried before](https://github.com/NixOS/nixpkgs/pull/141972).~ Actually, that never integrated the patches.  But still it would be a big task, and doesn't mean we shouldn't mark it broken in the mean time to make it easier to debug build failures.
