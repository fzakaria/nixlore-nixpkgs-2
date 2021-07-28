From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nmap: 7.80 -> 7.91
Date: Wed, 28 Jul 2021 20:33:33 +0000
Message-ID: <131861.c888602765@nixpkgs.nixlore.dev>
In-Reply-To: <131861@nixpkgs.nixlore.dev>
References: <131861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131861#issuecomment-888602765
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz ahh nice, just wanted to point out that `nmap` used to be on 7.80 for a reason, but didn't look into the current state :) 

I guess it makes sense then to add an alias from `nmap-unfree` to `nmap` in `aliases.nix`, correct?
