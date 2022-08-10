From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] soundux: init at 0.2.7
Date: Wed, 10 Aug 2022 09:48:43 +0000
Message-ID: <185858.r1067993792@nixpkgs.nixlore.dev>
In-Reply-To: <185858@nixpkgs.nixlore.dev>
References: <185858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185858#pullrequestreview-1067993792
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failing for me with `error: attribute 'startup_notification' missing`. Maybe you mean https://github.com/NixOS/nixpkgs/blob/nixos-22.05/pkgs/development/libraries/startup-notification/default.nix#L20 instead?
