From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pure-maps: 2.9.2 -> 3.0.0
Date: Fri, 22 Apr 2022 13:46:46 +0000
Message-ID: <169702.c1106533016@nixpkgs.nixlore.dev>
In-Reply-To: <169702@nixpkgs.nixlore.dev>
References: <169702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169702#issuecomment-1106533016
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 169702` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build and are new build failures:

- libsForQt512.mapbox-gl-qml: log was empty
- libsForQt512.maplibre-gl-native: log was empty
- libsForQt514.mapbox-gl-qml: log was empty
- libsForQt514.maplibre-gl-native: log was empty

3 packages built:

- libsForQt5.mapbox-gl-qml (libsForQt515.mapbox-gl-qml ,plasma5Packages.mapbox-gl-qml)
- libsForQt5.maplibre-gl-native (libsForQt515.maplibre-gl-native ,plasma5Packages.maplibre-gl-native)
- pure-maps
