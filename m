From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: enable security hardening flags
Date: Mon, 26 Apr 2021 09:10:25 +0000
Message-ID: <104091.c826657937@nixpkgs.nixlore.dev>
In-Reply-To: <104091@nixpkgs.nixlore.dev>
References: <104091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104091#issuecomment-826657937
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, they were quite free now so I added them, i.e. now it's full as the default nixpkgs/trunk jobset.

- - -
At some point it would be nice to separate the common (stdenv) changes from the package changes, I think, for better visibility.
