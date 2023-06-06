From: "farnoy" <farnoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ppp: 2.4.9 -> 2.5.0
Date: Tue, 06 Jun 2023 20:23:08 +0000
Message-ID: <217132.c1579393777@nixpkgs.nixlore.dev>
In-Reply-To: <217132@nixpkgs.nixlore.dev>
References: <217132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217132#issuecomment-1579393777
X-GitHub-Login: farnoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This upgrade broke NetworkManager PPPoE connections. I created an [issue upstream](https://gitlab.freedesktop.org/NetworkManager/NetworkManager/-/issues/1312). Note that this is different from the build issue mentioned earlier in this thread.
