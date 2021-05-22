From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/spacenavd: run as user service
Date: Sat, 22 May 2021 11:11:19 +0000
Message-ID: <118617.c846392865@nixpkgs.nixlore.dev>
In-Reply-To: <118617@nixpkgs.nixlore.dev>
References: <118617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118617#issuecomment-846392865
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built and tested.  FreeCAD with patched libspnav works with the upstream daemon.  After switching to the patched spacenavd, FreeCAD works and spnavcfg no longer requires sudo.
