From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/documentation: avoid copying nixpkgs subpaths"
Date: Wed, 05 Jan 2022 11:58:18 +0000
Message-ID: <153592.r844519296@nixpkgs.nixlore.dev>
In-Reply-To: <153592@nixpkgs.nixlore.dev>
References: <153592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153592#pullrequestreview-844519296
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

confirmed broken with pure flakes. would be nice to have this functionality, but no idea how to keep it. threading nixpkgs through the flakes machinery into here probably wouldn't help much either. @roberth any ideas? :slightly_frowning_face:

Reviewed-by: pennae <pennae@users.noreply.github.com>
