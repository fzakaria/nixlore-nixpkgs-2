From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpgme: fix failing patch downloads.
Date: Tue, 17 Aug 2021 19:35:46 +0000
Message-ID: <134354.c900576391@nixpkgs.nixlore.dev>
In-Reply-To: <134354@nixpkgs.nixlore.dev>
References: <134354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134354#issuecomment-900576391
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what's up, why the server is down and whether this other one is supposed to work in future.  We might keep both URLs by `urls = [ "url1" "url2" ];`
