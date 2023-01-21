From: "dev-null-undefined" <dev-null-undefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnma: 1.10.4 -> 1.10.6
Date: Sat, 21 Jan 2023 09:47:17 +0000
Message-ID: <211863.c1399218469@nixpkgs.nixlore.dev>
In-Reply-To: <211863@nixpkgs.nixlore.dev>
References: <211863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211863#issuecomment-1399218469
X-GitHub-Login: dev-null-undefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > it will be the first release containing fix that will be addressing the same issue as the patch did
>
> If you mean [this patch](https://gitlab.gnome.org/GNOME/libnma/-/commit/6c49565725d6ae1ee85a306bed86667e9479242c), It is part of 1.10.6, you can check which tag contains a specific commit in the GitLab web UI:
>
> https://user-images.githubusercontent.com/20080233/213860095-d193ee24-493c-4f77-8fad-87cc4bca83c9.png
>
> You can also [download the tarball](https://download.gnome.org/sources/libnma/1.10/libnma-1.10.6.tar.xz) and open `org.gnome.nm-applet.eap.gschema.xml.in` and check line 3 to see if the change is there.

You are correct I got confused by the other schema that still has the path and looks very similar.
