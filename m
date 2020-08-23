From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: fix libXScrnSaver dynamic dependency
Date: Sun, 23 Aug 2020 13:03:53 +0000
Message-ID: <95896.r473009690@nixpkgs.nixlore.dev>
In-Reply-To: <95896@nixpkgs.nixlore.dev>
References: <95896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95896#pullrequestreview-473009690
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I haven't tested that it really disables the screensavers, but all the versions build and the RPATH seems set up the right way (also in the result).

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
