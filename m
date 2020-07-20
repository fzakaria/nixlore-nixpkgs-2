From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python-gyp: update with python3 support + drop python2 dependency in nss build
Date: Mon, 20 Jul 2020 15:03:37 +0000
Message-ID: <93534.c661095874@nixpkgs.nixlore.dev>
In-Reply-To: <93534@nixpkgs.nixlore.dev>
References: <93534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93534#issuecomment-661095874
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The missing thing always seems to be libtool, so we can just try and give it libtool and see what that does.
