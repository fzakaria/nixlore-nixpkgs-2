From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd warns about `unmerged-usr` on NixOS
Date: Wed, 03 Aug 2022 17:45:58 +0000
Message-ID: <184826.c1204282156@nixpkgs.nixlore.dev>
In-Reply-To: <184826@nixpkgs.nixlore.dev>
References: <184826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184826#issuecomment-1204282156
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introducing more global state is likely to be a footgun in the future, I'm against this solution.
