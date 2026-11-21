From: "Nothing4You" <Nothing4You@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KeePassXC: Touch ID and Apple Watch unlock support on macOS doesn't work
Date: Sat, 21 Nov 2026 00:08:59 +0000
Message-ID: <241103.c7053820060@nixpkgs.nixlore.dev>
In-Reply-To: <241103@nixpkgs.nixlore.dev>
References: <241103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241103#issuecomment-7053820060
X-GitHub-Login: Nothing4You
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you think about having a separate `keepassxc-bin` package?
I expect that that would provide the desired functionality?
It could be kept darwin-only, as this issue is limited to that platform.

@SigmaSquadron @ryand56
