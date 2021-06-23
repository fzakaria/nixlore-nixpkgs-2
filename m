From: "caugner" <caugner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-desktop crashes on startup
Date: Wed, 23 Jun 2021 17:46:07 +0000
Message-ID: <127324.c867036916@nixpkgs.nixlore.dev>
In-Reply-To: <127324@nixpkgs.nixlore.dev>
References: <127324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127324#issuecomment-867036916
X-GitHub-Login: caugner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If that's the version.that is installed on that stable commit, then probably yes.

I checked and `release-21.05` still has `nextcloud-client` 3.2.1.

The issue could very well be fixed in 3.2.2, so you could try `nixos-unstable` (which has 3.2.2) to see if the issue is resolved there.
