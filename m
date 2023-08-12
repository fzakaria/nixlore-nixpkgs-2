From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: avr-gcc crashes because of -iframework option on macos
Date: Sat, 12 Aug 2023 18:56:56 +0000
Message-ID: <248206.c1676054625@nixpkgs.nixlore.dev>
In-Reply-To: <248206@nixpkgs.nixlore.dev>
References: <248206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248206#issuecomment-1676054625
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IDK if we support a multiple output system builds. There are all kinds of hooks that need to be run for `build` `host` `target`
