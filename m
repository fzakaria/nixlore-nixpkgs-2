From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kicad: add srcs parameter to allow configuring kicad versions
Date: Mon, 12 Oct 2020 18:25:05 +0000
Message-ID: <100066.c707277498@nixpkgs.nixlore.dev>
In-Reply-To: <100066@nixpkgs.nixlore.dev>
References: <100066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100066#issuecomment-707277498
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know it ruins the `git commit --fixup=` workflow, but could you please mention in that commit the fact that `base.nix` doesn't need the defaults to be specified in it?

Also, we'll definitely need a commit that mentions these api changes in `rl-2103.xml`.
