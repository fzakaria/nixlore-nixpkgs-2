From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Optionally install training data with libpostal
Date: Wed, 28 Jun 2023 15:49:03 +0000
Message-ID: <240179.rc1245431883@nixpkgs.nixlore.dev>
In-Reply-To: <240179.patch.95d91ecfa786@nixpkgs.nixlore.dev>
References: <240179@nixpkgs.nixlore.dev> <240179.patch.95d91ecfa786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240179#discussion_r1245431883
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpostal/default.nix b/pkgs/development/libraries/libpostal/default.nix

all changes in this file and `pkgs/top-level/all-packages.nix` should probably be in a single commit, with a summary line conforming to https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#submitting-changes (e.g. `libpostal: <brief description of changes>`)
