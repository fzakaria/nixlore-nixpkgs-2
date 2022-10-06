From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-sdk-crypto-nodejs: init at 0.1.0-beta.2
Date: Thu, 06 Oct 2022 11:55:33 +0000
Message-ID: <191129.c1269897235@nixpkgs.nixlore.dev>
In-Reply-To: <191129@nixpkgs.nixlore.dev>
References: <191129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191129#issuecomment-1269897235
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I let this linger because `matrix-appservice-irc` stopped depending on this.

I just need to drop the `matrix-appservice-irc` commit and bump to v0.1.0-beta.2. (`matrix-appservice-slack` depends on beta 1 though, guess we can hope it'll Just Work)?

Can do this + merge by the end of the day :)
