From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `gnome-control-center` does not launch
Date: Sun, 07 May 2023 13:09:27 +0000
Message-ID: <230493.c1537438821@nixpkgs.nixlore.dev>
In-Reply-To: <230493@nixpkgs.nixlore.dev>
References: <230493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230493#issuecomment-1537438821
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please try to run it with `G_MESSAGES_DEBUG=all`

What `XDG_CURRENT_DESKTOP` environment variable do you have? -> https://gitlab.gnome.org/GNOME/gnome-control-center/-/commit/fbf8886b91b597b7bacfa93623d0c6c176ae3e9a
