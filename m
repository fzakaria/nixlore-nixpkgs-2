From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sequoia: fix build by providing correct libclang output
Date: Tue, 18 May 2021 10:08:21 +0000
Message-ID: <123424.c843038763@nixpkgs.nixlore.dev>
In-Reply-To: <123424@nixpkgs.nixlore.dev>
References: <123424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123424#issuecomment-843038763
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already have an update at https://github.com/NixOS/nixpkgs/pull/122770 that somehow fixes the build without touching that line. I opened https://gitlab.com/sequoia-pgp/sequoia/-/merge_requests/1097 upstream and I'll merge  https://github.com/NixOS/nixpkgs/pull/122770 once I get a comment from upstream.
