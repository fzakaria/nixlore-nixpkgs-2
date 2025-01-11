From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unifi does not start in NixOS 23.05
Date: Sat, 11 Jan 2025 00:15:59 +0000
Message-ID: <236293.c2584944917@nixpkgs.nixlore.dev>
In-Reply-To: <236293@nixpkgs.nixlore.dev>
References: <236293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236293#issuecomment-2584944917
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using `services.unifi.mongodbPackage = pkgs.mongodb-6_0` on 24.11 quite happily w/ unifi8, so I'm sure 7.0 is fine too. That's how you pin a version, and it works great.
