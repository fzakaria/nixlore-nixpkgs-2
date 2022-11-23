From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: Allow configuring sidekiq processes
Date: Wed, 23 Nov 2022 14:36:31 +0000
Message-ID: <202408.c1325169019@nixpkgs.nixlore.dev>
In-Reply-To: <202408@nixpkgs.nixlore.dev>
References: <202408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202408#issuecomment-1325169019
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we add `mastodon-sidekiq.target` to combine all mastodon-sidekiq services or `mastodon.target` to combine all mastodon-* services
