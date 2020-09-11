From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: Temporarily ignore errors
Date: Fri, 11 Sep 2020 08:53:03 +0000
Message-ID: <97689.c690965266@nixpkgs.nixlore.dev>
In-Reply-To: <97689@nixpkgs.nixlore.dev>
References: <97689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97689#issuecomment-690965266
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, and tested switching my systems to a version with this PR - (even though on my systems `bootctl` didn't do a nonzero exit before)
