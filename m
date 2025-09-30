From: "hedefalk" <hedefalk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fetching paths from cache.nixos.org can get 'stuck'
Date: Tue, 30 Sep 2025 14:14:39 +0000
Message-ID: <160289.c3352413635@nixpkgs.nixlore.dev>
In-Reply-To: <160289@nixpkgs.nixlore.dev>
References: <160289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160289#issuecomment-3352413635
X-GitHub-Login: hedefalk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I just ran into this because I ctrl-z suspended a home-manager switch --flake .

I think this happened for me because I'm using an ai agent to help me with my nix setup within zed and it wants to verify directly in the agent flow with a `nix-darwin rebuild --switch` that times out.
