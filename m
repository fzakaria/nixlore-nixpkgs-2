From: "NANASHI0X74" <NANASHI0X74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Flutter: 2.10.1->3.0.4
Date: Mon, 16 May 2022 09:28:15 +0000
Message-ID: <173200.c1127440767@nixpkgs.nixlore.dev>
In-Reply-To: <173200@nixpkgs.nixlore.dev>
References: <173200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173200#issuecomment-1127440767
X-GitHub-Login: NANASHI0X74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, even if I do `git config --global --add safe.directory /nix/store/laky6zjwmm1imzdhr0rfb4m39zxwp40p-flutter-3.0.0-unwrapped` like it says in the command I still get this error:
```
Oops; flutter has exited unexpectedly: "ProcessException: Failed to find "/home/nanashi/.cache/flutter/dart-sdk/bin/dart" in the search path.
  Command: /home/nanashi/.cache/flutter/dart-sdk/bin/dart ".
```
I don't understand what change could have caused this either
