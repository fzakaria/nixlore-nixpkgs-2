From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: megacmd install fails
Date: Sun, 02 Jan 2022 22:19:57 +0000
Message-ID: <153230.c1003784329@nixpkgs.nixlore.dev>
In-Reply-To: <153230@nixpkgs.nixlore.dev>
References: <153230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153230#issuecomment-1003784329
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The relevant usptream bug is  meganz/MEGAcmd#590. It is due to a previous autoconf warning becoming an error.
