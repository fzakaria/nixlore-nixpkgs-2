From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos postgresql-backup: add `compression` option
Date: Thu, 05 Aug 2021 11:09:50 +0000
Message-ID: <132593.r723226016@nixpkgs.nixlore.dev>
In-Reply-To: <132593@nixpkgs.nixlore.dev>
References: <132593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132593#pullrequestreview-723226016
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Wait, the tests didn't run. Ofborg skips some evaluation errors and I don't think `toString` works the way you intend it to.
