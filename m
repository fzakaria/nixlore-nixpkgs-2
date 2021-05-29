From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gramps broken image
Date: Sat, 29 May 2021 17:56:55 +0000
Message-ID: <124700.c850873353@nixpkgs.nixlore.dev>
In-Reply-To: <124700@nixpkgs.nixlore.dev>
References: <124700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124700#issuecomment-850873353
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the pixbuf loaders are plugins, so perhaps it's something around (not) using them from some impure path.
