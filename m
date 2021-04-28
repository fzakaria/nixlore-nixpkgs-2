From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.async-upnp-client: 0.16.0 -> 0.16.1; python3Packages.clldutils: 3.7.0 -> 3.8.0; + deepmerge, sacn
Date: Wed, 28 Apr 2021 02:01:38 +0000
Message-ID: <120280.c828083726@nixpkgs.nixlore.dev>
In-Reply-To: <120280@nixpkgs.nixlore.dev>
References: <120280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120280#issuecomment-828083726
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dropped the anyio update from this change as it apparently broke jupyter_server. Moving to a dedicated pull request.

Result of `nixpkgs-review pr 120280` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  19 packages built:

- errbot
- home-assistant
- python38Packages.async-upnp-client
- python38Packages.clldutils
- python38Packages.deepmerge
- python38Packages.openhomedevice
- python38Packages.phonemizer
- python38Packages.pyipp
- python38Packages.sacn
- python38Packages.segments
- python39Packages.async-upnp-client
- python39Packages.clldutils
- python39Packages.deepmerge
- python39Packages.openhomedevice
- python39Packages.phonemizer
- python39Packages.pyipp
- python39Packages.sacn
- python39Packages.segments
- tts
