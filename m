From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Add option to pre-compress assets
Date: Sun, 10 Aug 2025 16:17:45 +0000
Message-ID: <239198.r3103677019@nixpkgs.nixlore.dev>
In-Reply-To: <239198@nixpkgs.nixlore.dev>
References: <239198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239198#pullrequestreview-3103677019
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did anybody actually measure if the improvements are noticeable?

CCing the actual Nextcloud maintainers as well: @bachp @britter @provokateurin @dotlambda 

> Would it make sense to add the nextcloud nixos tests to the nixos module's passthru.tests (so ofborg will run them on any change here)?


This is already the case for quite a while though?
