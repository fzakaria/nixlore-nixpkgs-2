From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iio-sensor-proxy: new service
Date: Thu, 22 Jul 2021 20:18:23 +0000
Message-ID: <131094.c885205262@nixpkgs.nixlore.dev>
In-Reply-To: <131094@nixpkgs.nixlore.dev>
References: <131094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131094#issuecomment-885205262
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I remember the the iio module being hard to discover for me because searching for "iio-sensor-proxy" in the configuration.nix manpage doesn't lead to anything. I guess that could be part of the reason as to why this PR was made.

I suggest updating the existing iio module option description to contain the keyword "iio-sensor-proxy".
