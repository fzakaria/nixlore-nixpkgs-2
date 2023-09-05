From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libpulsar: 2.10.2 -> 3.5.0, pythonPackages.pulsar: init at 3.4.1
Date: Tue, 05 Sep 2023 20:45:15 +0000
Message-ID: <243288.c1707287866@nixpkgs.nixlore.dev>
In-Reply-To: <243288@nixpkgs.nixlore.dev>
References: <243288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243288#issuecomment-1707287866
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @CorbanR the python client repository appears to be tested on Python 11, not higher so I guess it is "normal". Should I prevent Python 12 then?

For the time being we should probably not mark packages broken for 3.12 to eagerly.
