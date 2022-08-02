From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.lttng-modules: 2.13.2 -> 2.13.4
Date: Tue, 02 Aug 2022 19:11:23 +0000
Message-ID: <184863.c1203111160@nixpkgs.nixlore.dev>
In-Reply-To: <184863@nixpkgs.nixlore.dev>
References: <184863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184863#issuecomment-1203111160
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A bunch of errors relating to usage of tracepoints, I'll try pulling in specific patches for it.

Hm, that sounds like more work. Did you contact upstream? (If the current master fixes building against linux-5.18+, isn't that worth a release?)
