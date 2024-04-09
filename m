From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenRGB systemd service conflicts with user-level configurations
Date: Tue, 09 Apr 2024 03:06:35 +0000
Message-ID: <251220.c2044073149@nixpkgs.nixlore.dev>
In-Reply-To: <251220@nixpkgs.nixlore.dev>
References: <251220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251220#issuecomment-2044073149
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hit the rescan hardware, notice that none of the devices that were added (except for those built onto the computer) appear in the devices list.

Sounds like this is more of an upstream issue if a client can't have server correctly restart. Or there's some issue with a command being propagated.
