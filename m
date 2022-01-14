From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calls: 0.3.1 -> 41.1
Date: Fri, 14 Jan 2022 19:21:30 +0000
Message-ID: <136537.c1013392890@nixpkgs.nixlore.dev>
In-Reply-To: <136537@nixpkgs.nixlore.dev>
References: <136537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136537#issuecomment-1013392890
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `programs.calls.enable` should probably enable `programs.dconf.enable` by default, or error or at least warn if it isn't set.
> 
> Can someone please fix this?

Done. https://github.com/NixOS/nixpkgs/pull/155028
