From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyroma: fix tests phase
Date: Sat, 21 Aug 2021 02:16:50 +0000
Message-ID: <134261.c903038848@nixpkgs.nixlore.dev>
In-Reply-To: <134261@nixpkgs.nixlore.dev>
References: <134261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134261#issuecomment-903038848
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

although it causes rebuilding lots of packages, I think it can only be for the better because pyroma is already broken and therefore everything that depends on it is also broken
