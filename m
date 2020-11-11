From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wine{Unstable,Staging}: 5.20 -> 5.21 / wineStable: 5.0.2 -> 5.0.3 / airwave: mark as broken
Date: Wed, 11 Nov 2020 17:56:02 +0000
Message-ID: <103233.c725570326@nixpkgs.nixlore.dev>
In-Reply-To: <103233@nixpkgs.nixlore.dev>
References: <103233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103233#issuecomment-725570326
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I was working with airwave I rather had a warning because of a broken package with time to fix than something happening suddenly. If people already have that vstsdk version in their store, they can still build airwave and might have time to supply a proper fix themselves upstream.

@ikervagyok Added your wine-mono upgrade into this PR.
