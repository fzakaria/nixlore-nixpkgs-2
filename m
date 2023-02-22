From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] transmission: patch to load legacy openssl provider
Date: Wed, 22 Feb 2023 12:08:13 +0000
Message-ID: <216953.c1439914387@nixpkgs.nixlore.dev>
In-Reply-To: <216953@nixpkgs.nixlore.dev>
References: <216953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216953#issuecomment-1439914387
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff LGTM, haven't tested anything though.

As @vcunat mentioned, there's also #215316. However, maybe we should still go ahead with this PR, if we're going to keep transmission 3 around, as suggested in https://github.com/NixOS/nixpkgs/pull/215316#issuecomment-1435690066.

But I'll leave those decisions to the maintainers of this package.
