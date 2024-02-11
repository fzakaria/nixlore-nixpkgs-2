From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gossip: init at unstable-2023-09-07 WIP
Date: Sun, 11 Feb 2024 00:27:42 +0000
Message-ID: <253717.c1937369422@nixpkgs.nixlore.dev>
In-Reply-To: <253717@nixpkgs.nixlore.dev>
References: <253717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253717#issuecomment-1937369422
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I modified this package and got it to run. Video playpack works, but the audio doesn't seem to work. That's where I'm stuck.

This is for version 0.9, the latest release: https://github.com/emmanuelrosa/erosanix/tree/master/pkgs/gossip-full

Note: I'm using a custom Nix function not available in Nixpkgs to handle the .desktop icon. So that code will have to be replaced

![gossip-screenshot](https://github.com/NixOS/nixpkgs/assets/13485450/6d33cc06-0f0f-4581-9c77-5d19548ddc21)
