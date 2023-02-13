From: "vamega" <vamega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.prometheus-client: 0.15.0 -> 0.16.0
Date: Mon, 13 Feb 2023 18:24:20 +0000
Message-ID: <215880.c1428444648@nixpkgs.nixlore.dev>
In-Reply-To: <215880@nixpkgs.nixlore.dev>
References: <215880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215880#issuecomment-1428444648
X-GitHub-Login: vamega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, updated the commit message, and switched back to using `hash`.

Out of curiosity, would `pythonPackages.prometheus-client` have been an acceptable prefix to the commit message, since this package is in both `python310Packages` and `python311Packages`?
