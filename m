From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: Fix compatibility for openssl 3
Date: Sun, 25 Sep 2022 20:06:07 +0000
Message-ID: <192930.c1257269265@nixpkgs.nixlore.dev>
In-Reply-To: <192930@nixpkgs.nixlore.dev>
References: <192930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192930#issuecomment-1257269265
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah I see, thanks.

Has anybody tried applying https://github.com/mastodon/mastodon/commit/44b7be45f1161d6378dba13e083b3c05d90cf0fa ?
I'm currently trying to build that. Would rather apply an upstream fix than to use that flag...
