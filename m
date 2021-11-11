From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Darwin Application Launcher creation expression
Date: Thu, 11 Nov 2021 15:22:58 +0000
Message-ID: <131891.c966390513@nixpkgs.nixlore.dev>
In-Reply-To: <131891@nixpkgs.nixlore.dev>
References: <131891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131891#issuecomment-966390513
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everyone I know (including myself) using Nix on darwin to configure the whole system (i.e. with nix-darwin and home-manager) uses Homebrew to install casks because of the limitations Nix has in regards to providing usable gui app launchers. Providing darwin launchers for apps should not be optional, it is a great step forward for eliminating the use of Homebrew on macs in favor of nix and nixpkgs, there's basically no downside I can see to this.
