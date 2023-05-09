From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espanso: 0.7.3 -> 2.1.8
Date: Tue, 09 May 2023 20:33:02 +0000
Message-ID: <208949.c1540852816@nixpkgs.nixlore.dev>
In-Reply-To: <208949@nixpkgs.nixlore.dev>
References: <208949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208949#issuecomment-1540852816
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Espanso 0.7.3 is failing and it is part of https://github.com/NixOS/nixpkgs/issues/230712.

The changes in this PR are at least an improvement over a failed build, so I'd vouch for merging.

https://github.com/bobvanderlinden/nixpkgs/tree/espanso-update-2.1.8 handles a number of the feedback. Even if the package hasn't been fully worked out with all conventions, it at least fixes the problem of a failing build on master.
