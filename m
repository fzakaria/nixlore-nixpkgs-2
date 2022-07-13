From: "iosmanthus" <iosmanthus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Telegram on Wayland doesnt use system cursor theme.
Date: Wed, 13 Jul 2022 08:53:26 +0000
Message-ID: <181176.c1182951892@nixpkgs.nixlore.dev>
In-Reply-To: <181176@nixpkgs.nixlore.dev>
References: <181176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181176#issuecomment-1182951892
X-GitHub-Login: iosmanthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue is encountered in xorg + i3. I currently pinned `tdesktop` package to commit: 0c3bf3a5c3ab6be29138b88900c417660a284fbd to workaround this issue.
