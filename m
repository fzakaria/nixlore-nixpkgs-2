From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC] prometheus: 2.30.3 -> 2.33.3
Date: Sun, 20 Feb 2022 17:05:32 +0000
Message-ID: <156078.c1046280282@nixpkgs.nixlore.dev>
In-Reply-To: <156078@nixpkgs.nixlore.dev>
References: <156078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156078#issuecomment-1046280282
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see that much other options since both node2nix and npmlock2nix seem to be missing npm workspace support if we want a source-build of JS. But bth, if there's a usable prebuilt version of the frontend, we may want to check out how well it fits here.
