From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: signal-desktop cannot open links in the browser
Date: Tue, 02 Nov 2021 09:38:15 +0000
Message-ID: <124901.c957269112@nixpkgs.nixlore.dev>
In-Reply-To: <124901@nixpkgs.nixlore.dev>
References: <124901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124901#issuecomment-957269112
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked with the newest commit from nixos-unstable (running signal-desktop version is `5.22.0`) and sadly clicking links still doesn't open them in Firefox for me (trying with `signal-desktop --enable-features=UseOzonePlatform --ozone-platform=wayland`, `sway` version `1.6.1` and `firefox` version `93.0`). Anything I could do to help debug this or should I rather open a new issue?
