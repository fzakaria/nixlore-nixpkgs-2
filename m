From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: InfluxDB NixOS module uses `systemd.tmpfiles` for the datadir
Date: Wed, 10 Jun 2020 17:01:06 +0000
Message-ID: <89815.c642138330@nixpkgs.nixlore.dev>
In-Reply-To: <89815@nixpkgs.nixlore.dev>
References: <89815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89815#issuecomment-642138330
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately upstream isn't interested in changing the name. We asked.

I wouldn't say they're not interested - the [issue there](https://github.com/systemd/systemd/issues/12447) is still open - I assume it's just a lot of work and noone has gotten to it yet ;-)

I however don't think something is actionable here, at least until @aanderse 's RFC, so closing here.
