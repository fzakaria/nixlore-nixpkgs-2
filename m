From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: use one line per IP in /etc/hosts
Date: Wed, 04 Aug 2021 13:21:42 +0000
Message-ID: <119236.c892653695@nixpkgs.nixlore.dev>
In-Reply-To: <119236@nixpkgs.nixlore.dev>
References: <119236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119236#issuecomment-892653695
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems with resolved enabled, `hostname --fqdn` also broke: https://github.com/NixOS/nixpkgs/issues/132646
