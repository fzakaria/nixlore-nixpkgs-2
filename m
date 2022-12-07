From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-forgit: 22.11.0 -> 22.12.0
Date: Wed, 07 Dec 2022 16:26:29 +0000
Message-ID: <205011.r1208741749@nixpkgs.nixlore.dev>
In-Reply-To: <205011@nixpkgs.nixlore.dev>
References: <205011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205011#pullrequestreview-1208741749
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately this isn't going to work. In 22.11.0, the plugin is just a single file, but it's now been refactored, so it won't work without installing an extra file.
