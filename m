From: "asonix" <asonix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pict-rs: 0.3.3 -> 0.4.0
Date: Thu, 13 Jul 2023 12:42:39 +0000
Message-ID: <243218.c1634177239@nixpkgs.nixlore.dev>
In-Reply-To: <243218@nixpkgs.nixlore.dev>
References: <243218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243218#issuecomment-1634177239
X-GitHub-Login: asonix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pict-rs module needs to be updated as well since environment variables have changed. Theoretically you could leave the same nix config options and derive the new settings to make upgrades "just work"
