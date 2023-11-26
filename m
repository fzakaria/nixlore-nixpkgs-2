From: "romatthe" <romatthe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluidsynth: include libpipewire for pipewire audio driver
Date: Sun, 26 Nov 2023 16:01:59 +0000
Message-ID: <225076.c1826821772@nixpkgs.nixlore.dev>
In-Reply-To: <225076@nixpkgs.nixlore.dev>
References: <225076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225076#issuecomment-1826821772
X-GitHub-Login: romatthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar Sorry for the late reaction, I'm terrible at following up on PRs once a certain amount of time has passed.

There were no merge conflicts at present, however I did rebase with master to make sure there are no issues with the latest version of `libpipewire`. After giving it a short test, everything still seems to work just fine.

I will make sure to do another round of testing with `libpipewire` 1.0 soon, thanks to @luzpaz for pointing it out. I might wait a little bit until it hits master, unless that ends up taking too long.
