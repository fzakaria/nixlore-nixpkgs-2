From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Sun, 22 Jan 2023 19:43:05 +0000
Message-ID: <102547.c1399587566@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-1399587566
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto ACP seems to be ALSA Card Profile, as per:
https://pipewire.pages.freedesktop.org/wireplumber/configuration/alsa.html#device-properties

I have the same issues with HDMI output disappearing if I enabled it and disconnect my monitor.
I have no idea what's the consequence of disabling it though.. Would I need to manually declare my devices?
