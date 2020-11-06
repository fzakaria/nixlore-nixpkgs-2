From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pass-secret-service: init at unstable-2020-04-12
Date: Fri, 06 Nov 2020 18:04:25 +0000
Message-ID: <102764.c723221114@nixpkgs.nixlore.dev>
In-Reply-To: <102764@nixpkgs.nixlore.dev>
References: <102764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102764#issuecomment-723221114
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SuperSandro2000 These failures are in `dbus-next` package. This PR doesn't touch that package at all so the issue should be independent of this PR.

Yeah sure but I can't build this package on darwin without that dependency working.
