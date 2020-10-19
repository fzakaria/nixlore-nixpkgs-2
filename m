From: "bensleveritt" <bensleveritt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Visidata on macOS fails from ftpfs.py test
Date: Mon, 19 Oct 2020 13:34:38 +0000
Message-ID: <100595.c712160389@nixpkgs.nixlore.dev>
In-Reply-To: <100595@nixpkgs.nixlore.dev>
References: <100595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100595#issuecomment-712160389
X-GitHub-Login: bensleveritt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah ha, thanks @raboof, I was on Master. And on switching to unstable, it seems to have been resolved, so I updated my installation of Nixpkgs (to `nixpkgs-21.03pre246624.cfed29bfcb2`) and this issue has been resolved since `nixpkgs-21.03pre243353.6d4b93323e7`.

Thanks all!
