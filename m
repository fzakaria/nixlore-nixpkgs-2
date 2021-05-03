From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pari: 2.11.4 -> 2.13.0
Date: Mon, 03 May 2021 03:32:19 +0000
Message-ID: <102699.c831002173@nixpkgs.nixlore.dev>
In-Reply-To: <102699@nixpkgs.nixlore.dev>
References: <102699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102699#issuecomment-831002173
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres I tried upgrading, but there are many Sage tests that need fixing. The fixes are almost ready upstream, but not quite. As mentioned by @omasanori, the relevant Sage ticket is https://trac.sagemath.org/ticket/30801
