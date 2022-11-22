From: "klutchell" <klutchell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: logseq added support for the logseq protocol (`logseq://`), we don't have a handler for it
Date: Tue, 22 Nov 2022 20:42:17 +0000
Message-ID: <179359.c1324217142@nixpkgs.nixlore.dev>
In-Reply-To: <179359@nixpkgs.nixlore.dev>
References: <179359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179359#issuecomment-1324217142
X-GitHub-Login: klutchell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @necauqua in which version was it fixed? I still have the same issue in 0.8.9

The [fix](https://github.com/logseq/logseq/pull/7219) is in 0.8.11 which is currently in `nixos-unstable` and fixed the issue for me.
