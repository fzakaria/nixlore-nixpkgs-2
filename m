From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] python3Packages.keyring: disable keychain tests on darwin
Date: Thu, 22 Apr 2021 23:23:46 +0000
Message-ID: <120206.c825264371@nixpkgs.nixlore.dev>
In-Reply-To: <120206@nixpkgs.nixlore.dev>
References: <120206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120206#issuecomment-825264371
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure that was already in by the time? The `tests/backends/test_macOS.py` should be disabled.
