From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.pycurl` building failed
Date: Sat, 09 Apr 2022 11:45:57 +0000
Message-ID: <167971.c1093950159@nixpkgs.nixlore.dev>
In-Reply-To: <167971@nixpkgs.nixlore.dev>
References: <167971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167971#issuecomment-1093950159
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah, that was my issue, too. Thanks for posting your command, I think next time I'll use the `git bisect run` command as well. (Did the bisect manually)
