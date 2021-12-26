From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] temurin-bin: init, semeru-bin: init, adoptopenjdk-bin: remove 13, 14, 17
Date: Sun, 26 Dec 2021 16:53:47 +0000
Message-ID: <140364.c1001212175@nixpkgs.nixlore.dev>
In-Reply-To: <140364@nixpkgs.nixlore.dev>
References: <140364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140364#issuecomment-1001212175
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Mediathekview needs Java 17 for the latest version that also contains a security fix (upgrading log4j).

Is there a plan to backport this PR to 21.11?~~

Have found another mitigation for the Backports
