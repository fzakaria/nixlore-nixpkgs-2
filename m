From: "budimanjojo" <budimanjojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zellij stopped working
Date: Sun, 19 Feb 2023 13:44:44 +0000
Message-ID: <216961.c1435993375@nixpkgs.nixlore.dev>
In-Reply-To: <216961@nixpkgs.nixlore.dev>
References: <216961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216961#issuecomment-1435993375
X-GitHub-Login: budimanjojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same problem and rolled back to use zellij from stable repo. I believe this has to do with new rust version like the recent wezterm https://github.com/NixOS/nixpkgs/issues/216394
