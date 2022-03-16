From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] furnace: 0.5.6 -> dev66
Date: Wed, 16 Mar 2022 13:30:35 +0000
Message-ID: <164342.c1069132008@nixpkgs.nixlore.dev>
In-Reply-To: <164342@nixpkgs.nixlore.dev>
References: <164342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164342#issuecomment-1069132008
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `nix-update-script` is always using the latest created tag. Maybe `gitUpdater` can be used if you need to ignore some tags.
