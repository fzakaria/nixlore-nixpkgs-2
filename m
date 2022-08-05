From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arm-trusted-firmware: remove version parameter
Date: Fri, 05 Aug 2022 04:27:44 +0000
Message-ID: <185004.c1206029002@nixpkgs.nixlore.dev>
In-Reply-To: <185004@nixpkgs.nixlore.dev>
References: <185004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185004#issuecomment-1206029002
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000, I found an even simpler way to enforce this that doesn't depend on nix's FOD resolver being less smart than it could be.  Please see latest force-push at 7945f67b7e24a01ab0b57854e11c26524ea6ff2c.  If you really want the squashed version of what you approved it is at 808f543.
