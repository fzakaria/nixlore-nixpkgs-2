From: "ranfdev" <ranfdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blueprint-compiler: 2022-05-27 -> 0.2.0
Date: Fri, 01 Jul 2022 15:39:07 +0000
Message-ID: <177414.r1026378907@nixpkgs.nixlore.dev>
In-Reply-To: <177414@nixpkgs.nixlore.dev>
References: <177414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177414#pullrequestreview-1026378907
X-GitHub-Login: ranfdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Upon testing, `wrapPython` doesn't seem to be necessary anymore, so please remove anything related to `wrapPython`.
Otherwise, the changes are ok
