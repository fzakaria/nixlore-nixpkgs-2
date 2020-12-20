From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kafka: remove old versions
Date: Sun, 20 Dec 2020 15:59:31 +0000
Message-ID: <105781.c748625972@nixpkgs.nixlore.dev>
In-Reply-To: <105781@nixpkgs.nixlore.dev>
References: <105781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105781#issuecomment-748625972
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean adding aliases that throw an error that we removed the package rather than redirecting to a later version. This is nicer as it tells the end user what changed rather than failing to evaluate their config.
