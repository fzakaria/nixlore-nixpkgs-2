From: "MagicRB" <MagicRB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sway refuses to start with LightDM
Date: Tue, 15 Apr 2025 09:24:09 +0000
Message-ID: <146912.c2804408607@nixpkgs.nixlore.dev>
In-Reply-To: <146912@nixpkgs.nixlore.dev>
References: <146912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146912#issuecomment-2804408607
X-GitHub-Login: MagicRB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is kinda fixed by #398809, you just have to use `UWSM` around sway.
