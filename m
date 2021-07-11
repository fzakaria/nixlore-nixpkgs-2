From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golden-cheetah: 3.5 -> 3.6-DEV2107
Date: Sun, 11 Jul 2021 10:01:32 +0000
Message-ID: <121373.c877772779@nixpkgs.nixlore.dev>
In-Reply-To: <121373@nixpkgs.nixlore.dev>
References: <121373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121373#issuecomment-877772779
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, starting the AppImage official build (v3.5) with appimage-run gives me a warning about `R_HOME` missing, but successfully starts, imports and shows my ride.

So there's probably something missing in the NixOS build.
