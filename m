From: "lionello" <lionello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] D compiler update
Date: Mon, 13 Sep 2021 13:42:36 +0000
Message-ID: <135905.c918204471@nixpkgs.nixlore.dev>
In-Reply-To: <135905@nixpkgs.nixlore.dev>
References: <135905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135905#issuecomment-918204471
X-GitHub-Login: lionello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @lionello Doesn't the test failure break MacOS? Or is it something that was broken already?

That test fails on macOS 11.1+ and as far as I can tell it has been broken forever, including the current DMD in nixpkgs.
