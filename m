From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hjson: fix wrapper
Date: Sun, 29 Nov 2020 21:02:24 +0000
Message-ID: <105398.c735453396@nixpkgs.nixlore.dev>
In-Reply-To: <105398@nixpkgs.nixlore.dev>
References: <105398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105398#issuecomment-735453396
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CC @SuperSandro2000 @lukegb as a follow-up to https://github.com/NixOS/nixpkgs/pull/105309, I propose we simply `rm` the upstream wrappers; they don't really seem necessary.  Thoughts?
