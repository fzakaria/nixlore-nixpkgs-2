From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch: 0.4.0 -> 0.4.1
Date: Mon, 19 Jul 2021 08:34:48 +0000
Message-ID: <130508.c882358223@nixpkgs.nixlore.dev>
In-Reply-To: <130508@nixpkgs.nixlore.dev>
References: <130508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130508#issuecomment-882358223
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@siraben There was a commit added by @zowoq to change the meta to set platforms to all. I assume they did that to fix macOS. Unfortunately I have no experience with macOS, nor do I know how to test if it now works. Could you check if it is now alright?

PS: Did you manually add those `nix-preview` comments, or is that something automated that I could call upon too?
