From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-occ: replace sudo with su
Date: Wed, 03 Mar 2021 12:05:35 +0000
Message-ID: <114966.c789667114@nixpkgs.nixlore.dev>
In-Reply-To: <114966@nixpkgs.nixlore.dev>
References: <114966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114966#issuecomment-789667114
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This script just needs to be run as root, and then it would work just fine.

That statement doesn't sound true to me at all... but I haven't actually checked. It seems like there would be a ton of implications if you run this as another user than currently intended...
