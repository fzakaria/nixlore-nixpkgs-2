From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/navidrome: init module and test
Date: Thu, 04 Mar 2021 22:21:34 +0000
Message-ID: <106008.c790986226@nixpkgs.nixlore.dev>
In-Reply-To: <106008@nixpkgs.nixlore.dev>
References: <106008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106008#issuecomment-790986226
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sohalt does that mean that for example, if I have a `lidarr` service running as `lidarr`/`media` (user/group respectively) and make my music folder read/write accessible to the `media` group, then `systemd` won't be causing issues regarding access rights?
