From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Many Tree-sitter parsers are unable to be loaded by neovim.
Date: Sun, 08 Aug 2021 09:27:54 +0000
Message-ID: <132184.c894769285@nixpkgs.nixlore.dev>
In-Reply-To: <132184@nixpkgs.nixlore.dev>
References: <132184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132184#issuecomment-894769285
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is that still an issue? on latest nixos-unstable I cannot reproduce it. I'm getting errors for some grammars (ABI mismatch) but not for bash

As I side note, I recommend that you install the grammars this way:
https://nixos.org/manual/nixpkgs/unstable#idm140737316593248
