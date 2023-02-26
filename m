From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tdesktop?: .telegram-desktop-wrapped crashes because of QT_QPA_PLATFORM=wayland, but normal telegram-desktop starts up fine
Date: Sun, 26 Feb 2023 17:19:50 +0000
Message-ID: <218370.c1445413523@nixpkgs.nixlore.dev>
In-Reply-To: <218370@nixpkgs.nixlore.dev>
References: <218370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218370#issuecomment-1445413523
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

indeed, you were right. Removing those things fixed the issue. How can this be prevented in the first place though?
