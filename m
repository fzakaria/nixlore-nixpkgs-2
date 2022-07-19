From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundtouch: 2.2 -> 2.3.1 and update the repo URL
Date: Tue, 19 Jul 2022 10:48:27 +0000
Message-ID: <157171.c1188902358@nixpkgs.nixlore.dev>
In-Reply-To: <157171@nixpkgs.nixlore.dev>
References: <157171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157171#issuecomment-1188902358
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/.cache/nixpkgs-review/pr-157171-1]$ ./results/soundtouch/bin/soundstretch /tmp/sample4.wav /tmp/sample4-1.wav

   SoundStretch v2.3.1 -  Copyright (c) Olli Parviainen
=========================================================
author e-mail: <oparviai@iki.fi> - WWW: http://www.surina.net/soundtouch

This program is subject to (L)GPL license. Run "soundstretch -license" for
more information.

Uses 32bit floating point sample type in processing.

Processing the file with the following changes:
  tempo change = +0 %
  pitch change = +0 semitones
  rate change  = +0 %

Working...Done!
```
I haven't checked all of failed packages yet but at least some are unrelated to this PR.
