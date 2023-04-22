From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tts: 0.13.2 -> 0.13.3
Date: Sat, 22 Apr 2023 19:55:15 +0000
Message-ID: <227656.r1396773566@nixpkgs.nixlore.dev>
In-Reply-To: <227656@nixpkgs.nixlore.dev>
References: <227656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227656#pullrequestreview-1396773566
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The pypi site is not a proper hompage and if we can't run the tests, please set `doCheck = fallse` and include a comment why we cant run them.
