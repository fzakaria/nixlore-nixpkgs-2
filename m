From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.branca: 0.4.1 -> 0.4.2
Date: Sat, 02 Jan 2021 00:35:30 +0000
Message-ID: <108168.c753409975@nixpkgs.nixlore.dev>
In-Reply-To: <108168@nixpkgs.nixlore.dev>
References: <108168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108168#issuecomment-753409975
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 108168` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python37Packages.osmnx
- python38Packages.osmnx

  6 packages built:

- python37Packages.branca
- python37Packages.folium
- python38Packages.branca
- python38Packages.folium
- python39Packages.branca
- python39Packages.folium

some tests are failing probably due to sandbox
