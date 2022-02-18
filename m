From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exiv2: Add lib/static outputs, remove reference to gcc
Date: Fri, 18 Feb 2022 14:05:24 +0000
Message-ID: <131868.c1044579905@nixpkgs.nixlore.dev>
In-Reply-To: <131868@nixpkgs.nixlore.dev>
References: <131868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131868#issuecomment-1044579905
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change does look good to me.  And according to my test, it very significantly decreases the gnome ISO size (1.98 GiB), probably thanks to gcc.
