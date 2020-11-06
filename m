From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vdirsyncer: why is there a default plus a stable?
Date: Fri, 06 Nov 2020 17:07:30 +0000
Message-ID: <103026.c723193310@nixpkgs.nixlore.dev>
In-Reply-To: <103026@nixpkgs.nixlore.dev>
References: <103026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103026#issuecomment-723193310
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not have only default, pointing to the release?

Because the project is not maintained very well upstream. See: https://github.com/pimutils/vdirsyncer/issues/790

However, we maintainers probably haven't followed that thread and there has been some good progress there, so it may be worth it to recheck. Feel free to make a PR if you think we can be a bit more rigorous. Personally I don't use this package nowadays so I lack a strong opinion. Unccing myself.
