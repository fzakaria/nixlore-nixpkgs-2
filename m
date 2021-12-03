From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.testpath: fix tests on Darwin
Date: Fri, 03 Dec 2021 19:22:22 +0000
Message-ID: <145276.c985769465@nixpkgs.nixlore.dev>
In-Reply-To: <145276@nixpkgs.nixlore.dev>
References: <145276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145276#issuecomment-985769465
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it may be that both https://github.com/NixOS/nixpkgs/pull/146477 and https://github.com/NixOS/nixpkgs/pull/145752 were merged in staging, but I don't think Python 3.9.9 needs the `bpo-44689` patch.
