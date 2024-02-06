From: "subcidr" <subcidr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam crashes on launch
Date: Tue, 06 Feb 2024 19:12:43 +0000
Message-ID: <157533.c1930591431@nixpkgs.nixlore.dev>
In-Reply-To: <157533@nixpkgs.nixlore.dev>
References: <157533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157533#issuecomment-1930591431
X-GitHub-Login: subcidr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> do you have steam installed through `programs.steam.enable = true;`?

I just stumbled onto this issue, and adding this did solve it for me!
