From: "SimonBrandner" <SimonBrandner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Sat, 16 Mar 2024 19:05:45 +0000
Message-ID: <216245.c2002091684@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-2002091684
X-GitHub-Login: SimonBrandner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to get it working using [this hack](https://github.com/SimonBrandner/dotfiles/commit/36c71b1e5404efed477b06616f8369da389ce54a) though I am again getting the issue where `howdy` sometimes gets stuck unlocking. It also doesn't work from the SDDM and the Plasma lock screen
