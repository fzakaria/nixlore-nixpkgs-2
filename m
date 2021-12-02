From: "ylh" <ylh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plan9port: add DarwinTools to buildInputs on darwin
Date: Thu, 02 Dec 2021 01:12:26 +0000
Message-ID: <148087.c984201791@nixpkgs.nixlore.dev>
In-Reply-To: <148087@nixpkgs.nixlore.dev>
References: <148087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148087#issuecomment-984201791
X-GitHub-Login: ylh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I was thinking of doing that myself too; however, I'd strongly prefer to do that in a separate PR so this one (that consists of tangible fixes to the operational characteristics of the packaged software program) doesn't touch `all-packages.nix` and spend a week sitting in open becoming stale in the name of stylistic bikeshedding
