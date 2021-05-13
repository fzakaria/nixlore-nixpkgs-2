From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scikitlearn: disable flaky test
Date: Thu, 13 May 2021 23:17:54 +0000
Message-ID: <122687.c840888865@nixpkgs.nixlore.dev>
In-Reply-To: <122687@nixpkgs.nixlore.dev>
References: <122687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122687#issuecomment-840888865
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @rmcgibbo Do you know the exact hardware of our darwin hydra runners?

I do not. I'd say simply disabling the wider spectrum of tests described here: https://github.com/NixOS/nixpkgs/pull/122687#issuecomment-840143262 is the way to go.
