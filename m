From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gradle: use gradle properties instead of wrapper
Date: Tue, 17 Jan 2023 10:21:15 +0000
Message-ID: <207308.r1251283785@nixpkgs.nixlore.dev>
In-Reply-To: <207308@nixpkgs.nixlore.dev>
References: <207308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207308#pullrequestreview-1251283785
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tests seem to fail on Darwin:
 - https://github.com/NixOS/nixpkgs/pull/207308/checks?check_run_id=10620478181
 - https://github.com/NixOS/nixpkgs/pull/207308/checks?check_run_id=10621429760
 
 Any ideas on how to fix that, or disable the tests?

Reviewed-by: lorenzleutgeb <lorenzleutgeb@users.noreply.github.com>
