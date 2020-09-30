From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: create options for smaller derivation
Date: Wed, 30 Sep 2020 14:45:00 +0000
Message-ID: <98998.c701438014@nixpkgs.nixlore.dev>
In-Reply-To: <98998@nixpkgs.nixlore.dev>
References: <98998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98998#issuecomment-701438014
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Kloenk any chance you could keep this `udev = systemd` (but update the comment)? Maybe that's also what fails evaluation currently.

Otherwise I'd also gladly massage this in shape :-)
