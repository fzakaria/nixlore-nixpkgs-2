From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/prometheus/pihole: Remove interval argument.
Date: Fri, 16 Sep 2022 18:45:14 +0000
Message-ID: <191539.c1249693561@nixpkgs.nixlore.dev>
In-Reply-To: <191539@nixpkgs.nixlore.dev>
References: <191539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191539#issuecomment-1249693561
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should use `mkRemovedOptionModule`.
