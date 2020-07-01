From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pidgin: now builds and runs on osx
Date: Wed, 01 Jul 2020 07:28:10 +0000
Message-ID: <91882.c652244018@nixpkgs.nixlore.dev>
In-Reply-To: <91882@nixpkgs.nixlore.dev>
References: <91882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91882#issuecomment-652244018
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Mic92 was that posted to the correct PR? This code shouldn't affect anything in that library.

Well startup-notifications is one of pidgin's dependencies. I built with nix-review with also does a merge into current master before running the build.
