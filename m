From: "jankaifer" <jankaifer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireplumber: Failed to open media device at /dev/media0: No such file or directory
Date: Wed, 03 May 2023 19:24:56 +0000
Message-ID: <229727.c1533579129@nixpkgs.nixlore.dev>
In-Reply-To: <229727@nixpkgs.nixlore.dev>
References: <229727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229727#issuecomment-1533579129
X-GitHub-Login: jankaifer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So even with that config change it's flakey. I worked 2 times and failed once.

Oh, I didn't realize that `journalctl` shows logs even from previous boots (I never hard to use it since I switched to NixOS half a year ago). It doesn't show that error now.
