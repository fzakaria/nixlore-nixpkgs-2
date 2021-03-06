From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Sat, 06 Mar 2021 09:08:02 +0000
Message-ID: <102547.c791899873@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-791899873
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In #114482 how do I set `pulse.min.req = 32/48000` in `pipewire.config.pipewire-pulse`? If I set the value as a string, it is written with quotes in `/etc/pipewire/pipewire-pulse.conf` and PW doesn't pick that up.
