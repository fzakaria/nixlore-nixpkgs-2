From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: fix build with musl
Date: Thu, 24 Nov 2022 21:46:08 +0000
Message-ID: <202618.r1193656614@nixpkgs.nixlore.dev>
In-Reply-To: <202618@nixpkgs.nixlore.dev>
References: <202618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202618#pullrequestreview-1193656614
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't think applying this specific patch makes sense. The patch only makes sense in a broader picture together with [0ca5254c5d92aec675b76b4bfa72a6885cde6066](https://gitlab.gnome.org/GNOME/glib/-/commit/0ca5254c5d92aec675b76b4bfa72a6885cde6066)
