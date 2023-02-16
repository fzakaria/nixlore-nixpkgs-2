From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: 7.87.0 -> 7.88.0
Date: Thu, 16 Feb 2023 08:00:27 +0000
Message-ID: <216454.c1432670601@nixpkgs.nixlore.dev>
In-Reply-To: <216454@nixpkgs.nixlore.dev>
References: <216454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216454#issuecomment-1432670601
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems this upgrade has caused some issues for other distributions https://lore.kernel.org/distributions/e3306ab8-3656-3128-40f8-f76e6871a3a3@footclan.ninja/T/#u

Alpine reverted https://github.com/curl/curl/commit/8c762f59983a3e9e2b80fdb34aa5e08f1d9a1c7d in their package.
