From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: pass --with-build-sysroot=/
Date: Tue, 19 Jul 2022 19:15:14 +0000
Message-ID: <181943.c1189459528@nixpkgs.nixlore.dev>
In-Reply-To: <181943@nixpkgs.nixlore.dev>
References: <181943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181943#issuecomment-1189459528
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've also rebuilt using a version of this PR which removes the `&&hostPlatform==targetPlatform` and passes [`--with-build-sysroot` as suggested here](https://github.com/NixOS/nixpkgs/pull/181943#pullrequestreview-1043018418), and have started a new bootstrap with that.

This bootstrap completed successfully.
