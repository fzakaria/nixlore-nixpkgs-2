From: "mogenson" <mogenson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libffi: remove --disable-exec-static-tramp flag
Date: Tue, 03 Oct 2023 00:05:14 +0000
Message-ID: <257742.c1743945302@nixpkgs.nixlore.dev>
In-Reply-To: <257742@nixpkgs.nixlore.dev>
References: <257742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257742#issuecomment-1743945302
X-GitHub-Login: mogenson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt @SuperSandro2000 @vcunat @matthewbauer 

I think the `ofborg-eval-lib-tests` are failing with the message: `Could not build the ssl module!
Python requires a OpenSSL 1.1.1 or newer`. But that doesn't seem related to the change in this PR.

Does it seem like there's an interest in merging this change?
