From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pipewire: 0.3.18 -> 0.3.21
Date: Thu, 18 Feb 2021 23:26:22 +0000
Message-ID: <110615.c781702202@nixpkgs.nixlore.dev>
In-Reply-To: <110615@nixpkgs.nixlore.dev>
References: <110615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110615#issuecomment-781702202
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to be sure: Does your config file really not contain a line break before "module"? If that was a GitHub formatting error, please use triple backquotes :)

Edit: Oh, sorry, I didn't see the other comment. Yeah, it looks like you're using Pipewire 0.3.18 with the 0.3.21 config file, since your config file looks fine for 0.3.21 (except for the lack of line breaks).
