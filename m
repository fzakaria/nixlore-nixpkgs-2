From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [21.11] Can't Compose Email in Evolution (WebKitGtk issue)
Date: Fri, 15 Apr 2022 06:06:50 +0000
Message-ID: <168645.c1099880638@nixpkgs.nixlore.dev>
In-Reply-To: <168645@nixpkgs.nixlore.dev>
References: <168645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168645#issuecomment-1099880638
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, this is on 21.11, could you try to update to [3.42.4](https://gitlab.gnome.org/GNOME/evolution/-/tags/3.42.4) first?

I've updated to 3.42.4 and the issue persists. Downgrading webkitgtk resolves the issue. :(
