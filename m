From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv.mkDerivation: add better support for meson cross compiling
Date: Fri, 14 Jul 2023 12:02:11 +0000
Message-ID: <243436.c1635763171@nixpkgs.nixlore.dev>
In-Reply-To: <243436@nixpkgs.nixlore.dev>
References: <243436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243436#issuecomment-1635763171
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for your comments so far, I'll take a look again, if this can be solved without using these cross properties. It seems at least DPDK gained a meson option for the platform, I had not on the radar. I'll close if everything is working with this option and no changes to cross-properties are needed.

Awesome. Let us know if you find out about more general concerns that should be addressed in the cross compilation infrastructure.
