From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencascade: enable macOS build and add features
Date: Thu, 17 Sep 2020 03:44:02 +0000
Message-ID: <97661.r490221810@nixpkgs.nixlore.dev>
In-Reply-To: <97661@nixpkgs.nixlore.dev>
References: <97661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97661#pullrequestreview-490221810
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. Please mark as ready for review.

Could replace `meta = with stdenv.lib; {` with `meta = {` now.

Reviewed-by: veprbl <veprbl@users.noreply.github.com>
