From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: fix build with musl
Date: Thu, 24 Nov 2022 22:07:27 +0000
Message-ID: <202618.c1326862767@nixpkgs.nixlore.dev>
In-Reply-To: <202618@nixpkgs.nixlore.dev>
References: <202618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202618#issuecomment-1326862767
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perfect that we can use fetchpatch now. Just one nit: the commits are not both part of the same MR, so the comment is no longer accurate:
https://gitlab.gnome.org/GNOME/glib/-/merge_requests/3031
https://gitlab.gnome.org/GNOME/glib/-/merge_requests/3033
