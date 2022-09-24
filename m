From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Sat, 24 Sep 2022 18:30:22 +0000
Message-ID: <192285.r1119313680@nixpkgs.nixlore.dev>
In-Reply-To: <192285@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#pullrequestreview-1119313680
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

lgtm

Personally my setup generates static_dir in a derivation, although this is probably better suited towards a local nixos module

Also this doesn’t contain admin_fe which might make moderation harder on multi-user instances

Reviewed-by: ghost <ghost@users.noreply.github.com>
