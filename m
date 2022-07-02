From: "cid-chan" <cid-chan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [NixOS only] Option for Hyprland
Date: Sat, 02 Jul 2022 06:31:45 +0000
Message-ID: <179726.c1172845925@nixpkgs.nixlore.dev>
In-Reply-To: <179726@nixpkgs.nixlore.dev>
References: <179726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179726#issuecomment-1172845925
X-GitHub-Login: cid-chan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now, the project uses experimental feature in wlroots.
However, the project already has a flake and within it a nixosModule. You can use that one.
