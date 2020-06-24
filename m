From: "tokudan" <tokudan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidiaLegacy340 doesn't compile on nixos 20.03
Date: Wed, 24 Jun 2020 14:50:26 +0000
Message-ID: <91054.c648869002@nixpkgs.nixlore.dev>
In-Reply-To: <91054@nixpkgs.nixlore.dev>
References: <91054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91054#issuecomment-648869002
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build appears to work if updated to 340.108. Example: https://github.com/tokudan/nixpkgs/commit/e2ba3982e428ec5e9530bbd21b83e81c84a1cf4f.
I'm not using the driver, so I've got no sensible way of testing. Also I guess there are other checksums that need to be updated as well.
