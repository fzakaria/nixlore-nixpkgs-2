From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: fix plugin loading order
Date: Fri, 26 Aug 2022 19:17:23 +0000
Message-ID: <188205.c1228832717@nixpkgs.nixlore.dev>
In-Reply-To: <188205@nixpkgs.nixlore.dev>
References: <188205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188205#issuecomment-1228832717
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the test fails without the fix so all good. I will add a comment about why we need to set the rtp in a follow up PR.
