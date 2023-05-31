From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texinfo: add support for epub
Date: Wed, 31 May 2023 19:27:10 +0000
Message-ID: <235203.c1570816476@nixpkgs.nixlore.dev>
In-Reply-To: <235203@nixpkgs.nixlore.dev>
References: <235203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235203#issuecomment-1570816476
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Therefore it might be better e.g. to make it just optional here and expose as a separate `texinfoFull` top-level attribute.  (which also solves the problem of only being supported in some versions)
