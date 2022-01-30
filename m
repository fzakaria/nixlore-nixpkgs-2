From: "ivanbrennan" <ivanbrennan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pulseaudio: remove broken support for 32bit on 64bit systems
Date: Sun, 30 Jan 2022 04:16:55 +0000
Message-ID: <157352.c1025064961@nixpkgs.nixlore.dev>
In-Reply-To: <157352@nixpkgs.nixlore.dev>
References: <157352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157352#issuecomment-1025064961
X-GitHub-Login: ivanbrennan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@L-as You mentioned,
> The only scenario I can think of where this is still relevant is Steam with proprietary old 32-bit games that use ALSA directly, but you can just switch to PipeWire for that! Perhaps that's just something we should note in the release notes for the next NixOS release.

I'm not sure what action the notes should suggest to affected users. Could you advise?
