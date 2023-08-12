From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libspatialite: 5.0.1 -> 5.1.0
Date: Sat, 12 Aug 2023 10:55:52 +0000
Message-ID: <247563.c1675850926@nixpkgs.nixlore.dev>
In-Reply-To: <247563@nixpkgs.nixlore.dev>
References: <247563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247563#issuecomment-1675850926
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#248414 is not currently viable, as osmscout-server does not yet support valhalla > 3.2.1 (And at least for now, osmscout-server is the only package in nixpkgs that uses valhalla).
