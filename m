From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starship: 0.44.0 -> 0.45.0
Date: Wed, 30 Sep 2020 18:54:44 +0000
Message-ID: <99138.c701579434@nixpkgs.nixlore.dev>
In-Reply-To: <99138@nixpkgs.nixlore.dev>
References: <99138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99138#issuecomment-701579434
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Judging from the tests titles, writing to $HOME should result in a failure inside the build because of the sandbox.

Yeah I know. Sorry I wasn't clear. The tests are supposed to be disabled, and they are not. That's the problem I had yesterday.
