From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plan9port: unmark as broken on darwin
Date: Wed, 11 Aug 2021 23:42:23 +0000
Message-ID: <133535.c897232625@nixpkgs.nixlore.dev>
In-Reply-To: <133535@nixpkgs.nixlore.dev>
References: <133535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133535#issuecomment-897232625
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretty sure their overlay just sets `meta.broken = false`.
