From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vlc: DLNA/uPnP client doesn't work or detect anything
Date: Tue, 23 Apr 2024 13:51:33 +0000
Message-ID: <211419.c2072377455@nixpkgs.nixlore.dev>
In-Reply-To: <211419@nixpkgs.nixlore.dev>
References: <211419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211419#issuecomment-2072377455
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like the issue is that VLC only looks for stuff in one interface. Basically a upstream issue.
