From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] csvs-to-sqlite: linking `click` version `7` explicitly to pass build
Date: Sun, 12 Sep 2021 17:33:28 +0000
Message-ID: <137442.r752181240@nixpkgs.nixlore.dev>
In-Reply-To: <137442@nixpkgs.nixlore.dev>
References: <137442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137442#pullrequestreview-752181240
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Use `packageOverrides`, like I did for watson.

Also actually move the expression to a different directory.
