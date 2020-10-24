From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tests: follow-up to the closure reduction PR
Date: Sat, 24 Oct 2020 23:19:21 +0000
Message-ID: <101598.c716067694@nixpkgs.nixlore.dev>
In-Reply-To: <101598@nixpkgs.nixlore.dev>
References: <101598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101598#issuecomment-716067694
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj that is actually already the case. Due to the changes that @Ma27 merges the nixos-build-vms output defaults to the fullfeatured QEMU even thought the `driver` Attribute is used.
