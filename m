From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.adafruit-nrfutil: init at 0.5.3.post17
Date: Fri, 22 Jul 2022 14:18:39 +0000
Message-ID: <178558.c1192623282@nixpkgs.nixlore.dev>
In-Reply-To: <178558@nixpkgs.nixlore.dev>
References: <178558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178558#issuecomment-1192623282
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should I ensure Python 37, 38, 39, 310 and 311 compatibility?

Right now we only really care about 39 and 310. If 311 is more widely adopted in the ecosystem then eventually that one, too.
