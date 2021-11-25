From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: pid1 crash fix
Date: Thu, 25 Nov 2021 11:44:22 +0000
Message-ID: <147354.c979134665@nixpkgs.nixlore.dev>
In-Reply-To: <147354@nixpkgs.nixlore.dev>
References: <147354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147354#issuecomment-979134665
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've removed the rebase altogether, it'll probably need further updating when systemd unfreezes after release while this patch will always stay valid (at least until/if it's also backported upstream)
