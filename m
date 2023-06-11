From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: bubblewrap and disable gamemodeSupport by default
Date: Sun, 11 Jun 2023 20:42:22 +0000
Message-ID: <236655.r1473817794@nixpkgs.nixlore.dev>
In-Reply-To: <236655@nixpkgs.nixlore.dev>
References: <236655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236655#pullrequestreview-1473817794
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice!

For what it’s worth, this looses my qt system style, though that’s a minor annoyance compared to the won isolation.
(Binding `$HOME/.config` and `/run/current-system` fixes the style, but that’s a bit of a sledgehammer.)
