From: "heavyrain266" <heavyrain266@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] river: init at unstable-2021-04-08
Date: Wed, 14 Apr 2021 06:49:16 +0000
Message-ID: <119387.c819274325@nixpkgs.nixlore.dev>
In-Reply-To: <119387@nixpkgs.nixlore.dev>
References: <119387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119387#issuecomment-819274325
X-GitHub-Login: heavyrain266
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ofborg failed after adding callPackages to `all-packages.nix` because libudev is restricted for trusted users
