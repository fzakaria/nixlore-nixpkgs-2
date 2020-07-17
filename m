From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 89: electron-5.0.13: 1 advisory [6.8]
Date: Fri, 17 Jul 2020 14:52:31 +0000
Message-ID: <93257.c660150891@nixpkgs.nixlore.dev>
In-Reply-To: <93257@nixpkgs.nixlore.dev>
References: <93257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93257#issuecomment-660150891
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I sent a PR to upgrade the electron to latest in June - it is still waiting to be merged: https://github.com/NixOS/nixpkgs/pull/89758

Once this is merged I agree we should mark Electron <=5 as insecure.

I can even include this change into https://github.com/NixOS/nixpkgs/pull/89758 if that is desired.
