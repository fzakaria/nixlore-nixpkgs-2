From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vivaldi: Enable wayland support
Date: Wed, 16 Feb 2022 20:26:38 +0000
Message-ID: <126652.c1042206668@nixpkgs.nixlore.dev>
In-Reply-To: <126652@nixpkgs.nixlore.dev>
References: <126652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126652#issuecomment-1042206668
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `pipewire` to `buildInputs` doesn't seem to be enough, and vivaldi is still trying to do X11-based screen sharing. Vivaldi lacks an open issue tracker, so I think this is where I stop using it. :beers:
