From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.phonemizer: fix build
Date: Tue, 10 May 2022 14:43:04 +0000
Message-ID: <172274.c1122490868@nixpkgs.nixlore.dev>
In-Reply-To: <172274@nixpkgs.nixlore.dev>
References: <172274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172274#issuecomment-1122490868
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, this sounds like it might be related to Apple dropping dylib files in favor of the dylib caching mechanism?
