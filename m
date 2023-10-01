From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [Backport staging-23.05] gst_all_1.*,python3Packages.gst-python: 1.22.5 -> 1.22.6
Date: Sun, 01 Oct 2023 20:52:36 +0000
Message-ID: <257779.c1742198477@nixpkgs.nixlore.dev>
In-Reply-To: <257779@nixpkgs.nixlore.dev>
References: <257779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257779#issuecomment-1742198477
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-picked to `release-22.05` for testing, built all bumped packages successfully, nixos x86_64 & macos 10.15, `pkgsi686Linux`. Successfully built `gstreamer`, `gst-plugins-base`, `gst-plugins-good` `pkgsCross.aarch64-multiplatform` variants.
