From: "Aitanuqui" <Aitanuqui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME 42: On-screen keyboard broken
Date: Fri, 29 May 2026 12:26:47 +0000
Message-ID: <172629.c4574969579@nixpkgs.nixlore.dev>
In-Reply-To: <172629@nixpkgs.nixlore.dev>
References: <172629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172629#issuecomment-4574969579
X-GitHub-Login: Aitanuqui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was there a regression? **The OSK** —in tablet mode or when enabled from accessbility options— only shows up in text fields from gnome-shell's launcher, the search bar in the Clipboard Indicator extension and GDM's login. It **doesn't show up in gnome core apps or firefox.** The swipe gesture to bring it up works and the OSK does react to touch input.

This happens on GNOME 49 and GNOME 50 with NixOS 25.11 and 26.05. I used to have fedora 43 with GNOME 49, and I didn't have this problem.
