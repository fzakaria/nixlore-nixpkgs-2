From: "LogicalOverflow" <LogicalOverflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ytmdesktop: 1.13.0 -> v1.17.0
Date: Sat, 18 Jun 2022 14:36:40 +0000
Message-ID: <177793.c1159475814@nixpkgs.nixlore.dev>
In-Reply-To: <177793@nixpkgs.nixlore.dev>
References: <177793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177793#issuecomment-1159475814
X-GitHub-Login: LogicalOverflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the issue, but the `ytmdesktop` package does not package https://github.com/th-ch/youtube-music (which you linked in the issue), but https://github.com/ytmdesktop/ytmdesktop, whose latest stable release still is 1.13.0. I'll close this issue for now, but feel free to create a new packaging request (or to turn this issue into one and re-open it).

(Having had a quick look at it, it does look like an interesting alternative for me. I *might* get around to packaging it, but most likely not in the next few week.)
