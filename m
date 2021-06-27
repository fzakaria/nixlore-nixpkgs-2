From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovide: enable wayland usage without xwayland
Date: Sun, 27 Jun 2021 15:13:29 +0000
Message-ID: <128290.c869179289@nixpkgs.nixlore.dev>
In-Reply-To: <128290@nixpkgs.nixlore.dev>
References: <128290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128290#issuecomment-869179289
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it works on x11. I haven't tested on wayland and dont know if these changes are required. the few packages I've looked at seem to enable wayland inconditionnally so it should be fine on that side.
