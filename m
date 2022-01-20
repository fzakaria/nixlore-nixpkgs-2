From: "lamdor" <lamdor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.s3transfer: enable tests
Date: Thu, 20 Jan 2022 15:28:32 +0000
Message-ID: <154280.c1017624214@nixpkgs.nixlore.dev>
In-Reply-To: <154280@nixpkgs.nixlore.dev>
References: <154280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154280#issuecomment-1017624214
X-GitHub-Login: lamdor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I submitted a PR which ignores that test_compat on darwin. I've verified that then it is able to build s3transfer without any issue: https://github.com/NixOS/nixpkgs/pull/155896
