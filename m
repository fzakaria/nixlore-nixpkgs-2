From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests/vscodium: Fix race condition
Date: Wed, 10 Feb 2021 15:38:39 +0000
Message-ID: <112660.c776799129@nixpkgs.nixlore.dev>
In-Reply-To: <112660@nixpkgs.nixlore.dev>
References: <112660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112660#issuecomment-776799129
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I simplified the test further.

@ofborg build vscodium.passthru.tests
