From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: enable hardening mode
Date: Tue, 16 Feb 2021 09:07:45 +0000
Message-ID: <113190.c779692617@nixpkgs.nixlore.dev>
In-Reply-To: <113190@nixpkgs.nixlore.dev>
References: <113190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113190#issuecomment-779692617
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed video preview, need `RestrictAddressFamilies = [ "AF_NETLINK" ];`
