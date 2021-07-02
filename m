From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vala doesn't cross-compile
Date: Fri, 02 Jul 2021 12:39:17 +0000
Message-ID: <93248.c872966964@nixpkgs.nixlore.dev>
In-Reply-To: <93248@nixpkgs.nixlore.dev>
References: <93248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93248#issuecomment-872966964
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just re-checked and `vala` still doesn't cross-compile. However, I think we can close this issue as it provides little value and there should be enough other packages that don't cross-compile (and IIRC I only needed `dconf` to cross-compile, which works now). Feel free to re-open if you want.
