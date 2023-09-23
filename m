From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coredns: add support for plugins
Date: Sat, 23 Sep 2023 12:54:18 +0000
Message-ID: <256710.r1640900004@nixpkgs.nixlore.dev>
In-Reply-To: <256710@nixpkgs.nixlore.dev>
References: <256710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256710#pullrequestreview-1640900004
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Regarding the "newer CoreDNS rebuilds with older vendor": do we have a precedent for handling something like this in Nixpkgs? I don't believe we do, and there's no easy way to handle it, right?

Reviewed-by: KFearsoff <KFearsoff@users.noreply.github.com>
