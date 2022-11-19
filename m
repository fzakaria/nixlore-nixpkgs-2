From: "coreyberla" <coreyberla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nautilus navigates folders very slowly and ignores theming
Date: Sat, 19 Nov 2022 22:31:41 +0000
Message-ID: <197188.c1320983546@nixpkgs.nixlore.dev>
In-Reply-To: <197188@nixpkgs.nixlore.dev>
References: <197188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197188#issuecomment-1320983546
X-GitHub-Login: coreyberla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a bunch of performance improvements for list view here.  I wouldn't have expected performance (in 43.0) to be as bad as some are seeing in this thread.

https://gitlab.gnome.org/GNOME/nautilus/-/merge_requests/988

It would be interesting to hear whether the problems in this thread are in Grid View, List View, or both.
