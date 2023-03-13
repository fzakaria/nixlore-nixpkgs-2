From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] volatility: 2.6.1 -> unstable-2020-12-12, fix the build
Date: Mon, 13 Mar 2023 22:12:03 +0000
Message-ID: <184782.c1467039117@nixpkgs.nixlore.dev>
In-Reply-To: <184782@nixpkgs.nixlore.dev>
References: <184782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184782#issuecomment-1467039117
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are well past the time, where we support adding new python2 packages. In fact at this point we only support python2 as a build time dependency, not as a runtime dependency.
