From: "amesgen" <amesgen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-dash: 3.5.1 -> 3.6.0
Date: Wed, 18 Jan 2023 20:37:24 +0000
Message-ID: <211443.r1260734735@nixpkgs.nixlore.dev>
In-Reply-To: <211443@nixpkgs.nixlore.dev>
References: <211443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211443#pullrequestreview-1260734735
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds and runs fine :+1:

Note that this release adds a version flag, so we could add a version test, but it still has a bug, so this is not possible yet (at least without patching, which does not seem worth it for such a tiny thing) due to a bug: https://github.com/dlvhdr/gh-dash/issues/207#issuecomment-1384172541

Reviewed-by: amesgen <amesgen@users.noreply.github.com>
