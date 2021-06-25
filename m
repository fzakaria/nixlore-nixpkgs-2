From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: add optional lua support
Date: Fri, 25 Jun 2021 20:20:33 +0000
Message-ID: <127686.r693165902@nixpkgs.nixlore.dev>
In-Reply-To: <127686@nixpkgs.nixlore.dev>
References: <127686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127686#pullrequestreview-693165902
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

* [x] Diff LGTM
* [x] Commit LGTM
* [x] Builds locally with ``withLua ? true``
* [x] Trivially tested: ``./result/bin/dovecot --help``

Don't know anything about this package/have GUI/any other way of testing it.

Reviewed-by: drewrisinger <drewrisinger@users.noreply.github.com>
