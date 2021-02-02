From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetry2nix: 1.14.0 -> 1.15.2
Date: Tue, 02 Feb 2021 13:34:19 +0000
Message-ID: <111649.r581338483@nixpkgs.nixlore.dev>
In-Reply-To: <111649@nixpkgs.nixlore.dev>
References: <111649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111649#pullrequestreview-581338483
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The following changes need to be reverted:
 - pkg-config -> pkgconfig
 - lib -> stdenv.lib
 - mpi -> openmpi
