From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mfcj470dw-cupswrapper: fixed issue #147793
Date: Tue, 14 Dec 2021 23:36:10 +0000
Message-ID: <148146.r832153536@nixpkgs.nixlore.dev>
In-Reply-To: <148146@nixpkgs.nixlore.dev>
References: <148146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148146#pullrequestreview-832153536
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, Seems to expose the ppd and filter via appropriate paths which I expect fix the reported issue.

A suggestion for next time (not a must right now): shell can be improved by quoting paths.

Reviewed-by: jraygauthier <jraygauthier@users.noreply.github.com>
