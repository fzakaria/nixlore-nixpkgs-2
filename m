From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semgrep{,-core}: 0.112.1 -> 1.0.0
Date: Fri, 14 Oct 2022 21:05:56 +0000
Message-ID: <195838.c1279465230@nixpkgs.nixlore.dev>
In-Reply-To: <195838@nixpkgs.nixlore.dev>
References: <195838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195838#issuecomment-1279465230
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is the python script correct wrapped?

It was working fine until a couple versions ago when they added tomli as a dependency. tomli seems to be the only dependency with an issue 🤷‍♂️
