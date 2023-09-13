From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] dump_syms: 2.2.1 -> 2.2.2
Date: Wed, 13 Sep 2023 18:06:22 +0000
Message-ID: <255000.c1718089048@nixpkgs.nixlore.dev>
In-Reply-To: <255000@nixpkgs.nixlore.dev>
References: <255000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255000#issuecomment-1718089048
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build firefox-unwrapped.symbols
@ofborg build firefox-esr-115-unwrapped.symbols
@ofborg build thunderbird-unwrapped.symbols
