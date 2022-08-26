From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pulseaudioFull: fix wrapGApp wrapping, fix vm tests
Date: Fri, 26 Aug 2022 08:10:32 +0000
Message-ID: <180976.c1228191415@nixpkgs.nixlore.dev>
In-Reply-To: <180976@nixpkgs.nixlore.dev>
References: <180976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180976#issuecomment-1228191415
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally managed to build this on my laptop. Pulseaudio is still working fine (audio playback, device switching, Bluetooth audio) and a `pacmd info` now succeeds.
