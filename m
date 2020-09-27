From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.accerciser: 3.36.3 -> 3.38.0
Date: Sun, 27 Sep 2020 15:39:48 +0000
Message-ID: <98924.c699650835@nixpkgs.nixlore.dev>
In-Reply-To: <98924@nixpkgs.nixlore.dev>
References: <98924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98924#issuecomment-699650835
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ryantm Weird, did the blacklisting not take hold?

@jtojnar I think the updateScript is bypassing some of the Skiplist checks incorrectly, sorry.
