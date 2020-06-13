From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-engineio: build on macOS
Date: Sat, 13 Jun 2020 11:41:54 +0000
Message-ID: <90033.c643611806@nixpkgs.nixlore.dev>
In-Reply-To: <90033@nixpkgs.nixlore.dev>
References: <90033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90033#issuecomment-643611806
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you either disable or fix new dependencies that are now failing because of enabling this?

`appdaemon` is building on multi-user nix.
