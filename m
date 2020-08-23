From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos starts rngd on default installs
Date: Sun, 23 Aug 2020 16:48:07 +0000
Message-ID: <96067.c678797156@nixpkgs.nixlore.dev>
In-Reply-To: <96067@nixpkgs.nixlore.dev>
References: <96067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96067#issuecomment-678797156
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy Any device with a TPM (incl. an fTPM) registers to Linux as having an hardware RNG.  So, pretty-much all desktop and server x86 systems, at least?
