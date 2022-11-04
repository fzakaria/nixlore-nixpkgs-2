From: "sg2002" <sg2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE won't build on i686
Date: Fri, 04 Nov 2022 11:00:40 +0000
Message-ID: <195710.c1303266365@nixpkgs.nixlore.dev>
In-Reply-To: <195710@nixpkgs.nixlore.dev>
References: <195710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195710#issuecomment-1303266365
X-GitHub-Login: sg2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Upower issue is already reported upstream](https://gitlab.freedesktop.org/upower/upower/-/issues/214). Seems like some kind of Python integer precision issue, I'll make an MR to fix it.
