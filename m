From: "accelbread" <accelbread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.11] emacs: build pgtk variant with full image support
Date: Thu, 05 Jan 2023 17:13:27 +0000
Message-ID: <207347.c1372496665@nixpkgs.nixlore.dev>
In-Reply-To: <207347@nixpkgs.nixlore.dev>
References: <207347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207347#issuecomment-1372496665
X-GitHub-Login: accelbread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also use stable with emacs overlay; I'd argue this is a bug since enabling the pgtk parameter does not work correctly, and this fixes that.
