From: "celestefox" <celestefox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Wed, 26 May 2021 14:42:43 +0000
Message-ID: <102547.c848828561@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-848828561
X-GitHub-Login: celestefox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's a known problem with the steam beta client and not related to using pipewire as your audio server: #124308. A fix is apparently in the works upstream. Meanwhile you can work around it with the override you posted or by reverting to the stable version of the steam client by deleting `~/.steam/steam/package/beta`.

Aah, thank you! Was just coincidental timing then.
