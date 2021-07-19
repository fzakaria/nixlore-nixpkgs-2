From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebsockets: remove runtime reference to GCC (closure size)
Date: Mon, 19 Jul 2021 16:26:07 +0000
Message-ID: <130622.c882685727@nixpkgs.nixlore.dev>
In-Reply-To: <130622@nixpkgs.nixlore.dev>
References: <130622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130622#issuecomment-882685727
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think setting `-DLWS_WITHOUT_TESTAPPS=ON` also would've worked, but I guess this is fine.
