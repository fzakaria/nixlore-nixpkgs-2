From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: use python3 by default
Date: Sat, 02 Jan 2021 17:18:03 +0000
Message-ID: <107119.c753502828@nixpkgs.nixlore.dev>
In-Reply-To: <107119@nixpkgs.nixlore.dev>
References: <107119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107119#issuecomment-753502828
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose we could just hack it in here:
https://github.com/NixOS/nixpkgs/blob/d47eae33b0c01add740007f5cf83f3faeb0dc12d/pkgs/tools/typesetting/tex/texlive/bin.nix#L326-L328
