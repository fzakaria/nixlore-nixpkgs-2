From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] plasma5Packages: restrict platforms
Date: Mon, 24 Apr 2023 21:01:31 +0000
Message-ID: <228016.c1520820194@nixpkgs.nixlore.dev>
In-Reply-To: <228016@nixpkgs.nixlore.dev>
References: <228016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228016#issuecomment-1520820194
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I'm marking the platforms according to https://api.kde.org/frameworks/. I'm now only marking BluezQt, ModemManagerQt and NetworkManagerQt as Linux-only, and the other frameworks in this PR Linux+FreeBSD-only.
