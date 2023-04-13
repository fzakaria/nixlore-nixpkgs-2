From: "mbledkowski" <mbledkowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nmap: script-updatedb crashes
Date: Thu, 13 Apr 2023 12:19:38 +0000
Message-ID: <225910.c1506868106@nixpkgs.nixlore.dev>
In-Reply-To: <225910@nixpkgs.nixlore.dev>
References: <225910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225910#issuecomment-1506868106
X-GitHub-Login: mbledkowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems, that I needed to create `~/.nmap/scripts` in order for this option to execute properly.
I feel like this issue can be closed now.
