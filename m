From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Rewrite raspberrypi-builder.sh based on extlinux
Date: Tue, 08 Sep 2020 20:35:09 +0000
Message-ID: <91295.c689121086@nixpkgs.nixlore.dev>
In-Reply-To: <91295@nixpkgs.nixlore.dev>
References: <91295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91295#issuecomment-689121086
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to make sure I get it: we still want shellcheck to be from `buildPackages` because checking happens on the builder not the target?
