From: "kubek2k" <kubek2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pango: fix when x11 is disabled
Date: Sun, 14 Mar 2021 17:54:25 +0000
Message-ID: <116299.c798949595@nixpkgs.nixlore.dev>
In-Reply-To: <116299@nixpkgs.nixlore.dev>
References: <116299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116299#issuecomment-798949595
X-GitHub-Login: kubek2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar can you assure that Xft is not used when X11 is disabled as well? - we could then close my PR
