From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-wayland: fix ScreenCast #106812
Date: Wed, 16 Dec 2020 21:15:17 +0000
Message-ID: <106815.c747031580@nixpkgs.nixlore.dev>
In-Reply-To: <106815@nixpkgs.nixlore.dev>
References: <106815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106815#issuecomment-747031580
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the github pull request title, but we need the commit messages to be reworded.

Also substituting "reenable" with "fix" is not really sufficient in explaining the how and why. Here's a boiler plate, don't be afraid to use multiple lines.
```
firefox-wayland: fix screen sharing using pipewire

<Describe here what was broken and how you resolved it>

Fixes: #106812
```
This is also in line with the requirements of [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#submitting-changes).
