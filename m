From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions: auto-update
Date: Sun, 14 Nov 2021 14:03:16 +0000
Message-ID: <145382.c968296825@nixpkgs.nixlore.dev>
In-Reply-To: <145382@nixpkgs.nixlore.dev>
References: <145382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145382#issuecomment-968296825
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> disable-unredirect-fullscreen-windows

IMO it makes more sense to call it the same as it is found on <https://extensions.gnome.org>. Since that is the name a user is used to and will probably search for. What would make sense is to create an alias for the other extension and that way we can call the new one `disable-unredirect-fullscreen-windows-2`.
