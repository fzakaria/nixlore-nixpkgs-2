From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntrack: use python3
Date: Sun, 30 Jan 2022 07:07:14 +0000
Message-ID: <157363.c1025084927@nixpkgs.nixlore.dev>
In-Reply-To: <157363@nixpkgs.nixlore.dev>
References: <157363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157363#issuecomment-1025084927
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am surprised this works looking at the forever unchanged source: https://bazaar.launchpad.net/~asac/ntrack/main/view/head:/configure.ac#L56

Maybe it is optional and it is the same as removing `python2` altogether?
