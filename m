From: "brainrake" <brainrake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: should nix.settings.trusted-users warn about root-equivalency?
Date: Sun, 23 Mar 2025 21:36:02 +0000
Message-ID: <231408.c2746478556@nixpkgs.nixlore.dev>
In-Reply-To: <231408@nixpkgs.nixlore.dev>
References: <231408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231408#issuecomment-2746478556
X-GitHub-Login: brainrake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Managed to get [that check in omnix-health](https://github.com/juspay/omnix/issues/409) disabled by default but it's still in there. It should check and complain for the opposite.
