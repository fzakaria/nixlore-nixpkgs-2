From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove `nixpkgs.config.pulseaudio`; build packages with Pulse support by default
Date: Sat, 25 Sep 2021 20:10:27 +0000
Message-ID: <139344.c927177065@nixpkgs.nixlore.dev>
In-Reply-To: <139344@nixpkgs.nixlore.dev>
References: <139344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139344#issuecomment-927177065
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the point of having this was because some people didn't want any semblance of pulseaudio on their system. Overriding every one of those packages is a lot more work and breaks behaviors from the past.
