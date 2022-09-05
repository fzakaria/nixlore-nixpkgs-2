From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exportarr: init at 1.1.0
Date: Mon, 05 Sep 2022 13:18:46 +0000
Message-ID: <183772.c1237014790@nixpkgs.nixlore.dev>
In-Reply-To: <183772@nixpkgs.nixlore.dev>
References: <183772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183772#issuecomment-1237014790
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- This should be moved into `pkgs/servers/monitoring/prometheus`.
- What's up with all the short opts in ldFlags, isn't there something more readable?
- Why force a static build for Linux systems?
