From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove `nixpkgs.config.pulseaudio`; build packages with Pulse support by default
Date: Fri, 24 Nov 2023 22:38:53 +0000
Message-ID: <139344.c1826119034@nixpkgs.nixlore.dev>
In-Reply-To: <139344@nixpkgs.nixlore.dev>
References: <139344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139344#issuecomment-1826119034
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 I know you were doing some clean up of `nixpkgs.config`. Do we still use it as an awkward internal feature flag? I'm trying to figure out if this (and another related issue where webkit-gtk was cache-missing if this was set) are old and can be closed.
