From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: Introduce ldflags argument
Date: Fri, 04 Jun 2021 00:20:34 +0000
Message-ID: <125520.c854267426@nixpkgs.nixlore.dev>
In-Reply-To: <125520@nixpkgs.nixlore.dev>
References: <125520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125520#issuecomment-854267426
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can this be backported to 21.05 or is it too late?

I think backporting this would be fine and may even be somewhat necessary so that go package backports aren't a hassle.
