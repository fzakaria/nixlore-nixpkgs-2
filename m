From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ngtcp2-gnutls: 0.8.1 -> 0.9.0
Date: Fri, 23 Sep 2022 14:02:31 +0000
Message-ID: <192607.c1256256995@nixpkgs.nixlore.dev>
In-Reply-To: <192607@nixpkgs.nixlore.dev>
References: <192607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192607#issuecomment-1256256995
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah yeah, these `knot-dns` tests on darwins are a bit timing-sensitive.  No real issue.  Upstream already has some improvements there, but not in a release yet.
