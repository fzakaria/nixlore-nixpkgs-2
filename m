From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] samba: 4.12.6 -> 4.13.3
Date: Sun, 20 Dec 2020 20:38:16 +0000
Message-ID: <105486.c748667787@nixpkgs.nixlore.dev>
In-Reply-To: <105486@nixpkgs.nixlore.dev>
References: <105486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105486#issuecomment-748667787
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 From what I can tell `pysmbc` doesn't build on darwin on master either
I think `smbclient` is broken too. I'm trying to figure out the reason but I'm not a darwin expert.

However I don't think we should block this PR if the issue was present on master before.
