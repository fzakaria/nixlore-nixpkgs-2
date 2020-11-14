From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontconfig: build manpages, install them in bin output
Date: Sat, 14 Nov 2020 18:57:55 +0000
Message-ID: <103725.r530597568@nixpkgs.nixlore.dev>
In-Reply-To: <103725@nixpkgs.nixlore.dev>
References: <103725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103725#pullrequestreview-530597568
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

OK, though I'm not sure about the `man3` part... perhaps that's not really suitable there.  (It's over two hundred pages; there might be noticeable overhead in some cases.  And they seem less likely to be useful.)

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
