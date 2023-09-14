From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openvpn3: Add support for systemd-resolved
Date: Thu, 14 Sep 2023 11:07:42 +0000
Message-ID: <242371.r1626631538@nixpkgs.nixlore.dev>
In-Reply-To: <242371@nixpkgs.nixlore.dev>
References: <242371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242371#pullrequestreview-1626631538
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems like your suggestion is best. Also I tested building without systemd in inputs, and it built, but I'm not sure if it's really working, so let's leave it in inputs.

Reviewed-by: KFearsoff <KFearsoff@users.noreply.github.com>
