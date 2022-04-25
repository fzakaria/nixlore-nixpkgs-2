From: "twitchyliquid64" <twitchyliquid64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.22.2 -> 1.24.0
Date: Mon, 25 Apr 2022 23:58:51 +0000
Message-ID: <169896.c1109152005@nixpkgs.nixlore.dev>
In-Reply-To: <169896@nixpkgs.nixlore.dev>
References: <169896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169896#issuecomment-1109152005
X-GitHub-Login: twitchyliquid64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@epk to do that we would need to backport all the Go 1.18 machinery or bring in tailscale-go - not sure if either of those would be palatable to upstream.
