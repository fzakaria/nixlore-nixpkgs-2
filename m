From: "JeffreyBenjaminBrown" <JeffreyBenjaminBrown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice: No package 'mdds-2.0' found
Date: Sun, 29 Jan 2023 23:18:49 +0000
Message-ID: <212556.c1407799434@nixpkgs.nixlore.dev>
In-Reply-To: <212556@nixpkgs.nixlore.dev>
References: <212556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212556#issuecomment-1407799434
X-GitHub-Login: JeffreyBenjaminBrown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this issue closed because it is solved? It's still happening to me: If I include `libreoffice` in my config, `nixos-rebuild` fails with the message `No package 'mdds-2.0' found`. If I exclude `libreoffice` from my config, rebuilding succeeds.

I'm using the `nixos-unstable` channel.
