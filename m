From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Fortran: disable stackprotector hardening on darwin aarch64
Date: Wed, 13 Apr 2022 11:08:29 +0000
Message-ID: <151983.c1097921221@nixpkgs.nixlore.dev>
In-Reply-To: <151983@nixpkgs.nixlore.dev>
References: <151983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151983#issuecomment-1097921221
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build hung on `openmoji` overnight so I didn't get to see the results of the last 30 or so builds.

Log is here: https://gist.github.com/ConnorBaker/bff75b430c76c88bdcbe68b874a80fad.

I'm going to see if I can restart it to get it to finish.

EDIT: It just ended up trying to build all of them again, and I don't want to spend another 24h letting it do that.
