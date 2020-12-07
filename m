From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: journald: log nixos-version in entries
Date: Mon, 07 Dec 2020 18:01:14 +0000
Message-ID: <106081.c740082442@nixpkgs.nixlore.dev>
In-Reply-To: <106081@nixpkgs.nixlore.dev>
References: <106081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106081#issuecomment-740082442
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure - we don't fully switch to a new system, except if we reboot. We might still have an older booted system / kernel around.

IMHO, it might be enough to also ask about logs from system activation in error reports (and maybe providing them in a more structured way).
