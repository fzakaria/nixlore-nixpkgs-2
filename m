From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: don't use generated luasocket
Date: Sat, 30 May 2020 12:43:39 +0000
Message-ID: <89145.c636326018@nixpkgs.nixlore.dev>
In-Reply-To: <89145@nixpkgs.nixlore.dev>
References: <89145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89145#issuecomment-636326018
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if the luarocks version of luasocket is too old, can't they do another release ? alternatively we could switch to a fork on luarocks since it's clearer to swap sources than having 2 luasockets in nixpkgs.
