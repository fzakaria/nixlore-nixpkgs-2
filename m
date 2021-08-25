From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yabridge is incompatible with wine 6.15
Date: Wed, 25 Aug 2021 20:32:17 +0000
Message-ID: <135603.c905853228@nixpkgs.nixlore.dev>
In-Reply-To: <135603@nixpkgs.nixlore.dev>
References: <135603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135603#issuecomment-905853228
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like there is a patch that we could apply to wine? https://bugs.winehq.org/show_bug.cgi?id=51596#c3 
Don't know if that one will end up in 6.16 already - that should be just around the corner.
