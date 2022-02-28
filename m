From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin: deprecate phases
Date: Mon, 28 Feb 2022 13:48:20 +0000
Message-ID: <161270.c1054274604@nixpkgs.nixlore.dev>
In-Reply-To: <161270@nixpkgs.nixlore.dev>
References: <161270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161270#issuecomment-1054274604
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wanted to note that since a new bootstrap-tools tarball and a full stdenv rebuild is quite a big pill to swallow for the x86_64-darwin Hydra and this is a fairly low priority change, it would be great if maintainers could find some other stdenv rebuild to pair this with when merging to staging.

(Just a suggestion.)
