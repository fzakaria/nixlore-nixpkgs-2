From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: COSMIC Desktop Environment
Date: Mon, 15 Dec 2025 10:59:41 +0000
Message-ID: <259641.c3655021045@nixpkgs.nixlore.dev>
In-Reply-To: <259641@nixpkgs.nixlore.dev>
References: <259641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259641#issuecomment-3655021045
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The difference between the unstable channels (`nixpkgs-unstable`, `nixos-unstable-small` and `nixos-unstable`) is precisely their respective release blockers.
They don't expect the same tests to pass before being allowed to move forward.
This is why they don't move at the same speed.
