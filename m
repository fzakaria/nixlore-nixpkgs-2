From: "babariviere" <babariviere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: fix on darwin
Date: Tue, 25 May 2021 14:53:02 +0000
Message-ID: <123298.c847937574@nixpkgs.nixlore.dev>
In-Reply-To: <123298@nixpkgs.nixlore.dev>
References: <123298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123298#issuecomment-847937574
X-GitHub-Login: babariviere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could it be that sandbox is enabled by default on master, so you need to explicitly disable it?

I have explicitly disabled the sandbox, so I don't think it's the case.

> Could you please also get a log with NIX_DEBUG=1

Do you want me to run it with the new master version or the previous one?
