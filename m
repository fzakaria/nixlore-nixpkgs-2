From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-wayland: fix ScreenCast #106812
Date: Fri, 25 Dec 2020 14:20:45 +0000
Message-ID: <106815.c751256108@nixpkgs.nixlore.dev>
In-Reply-To: <106815@nixpkgs.nixlore.dev>
References: <106815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106815#issuecomment-751256108
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did the same tests with the PR cherry-picked on top of the release-20.09 branch.
Screen sharing from firefox is working fine 👍

I pushed the rebuilt firefox-wayland to cachix if someone else want to use/test ist: https://app.cachix.org/cache/firefox-wayland-pipewire-patched
