From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss: enable libpkix build
Date: Wed, 29 Jul 2020 18:48:49 +0000
Message-ID: <94188.c665838503@nixpkgs.nixlore.dev>
In-Reply-To: <94188@nixpkgs.nixlore.dev>
References: <94188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94188#issuecomment-665838503
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this and temporarily resurrect the current `nss` "version" just for `cacert`?  (which doesn't retain any reference anyway)  EDIT: in order to keep the rebuilds down, revert that part on staging.
