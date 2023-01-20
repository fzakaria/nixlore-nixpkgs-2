From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allowing NixOS VM's to be run on macOS
Date: Fri, 20 Jan 2023 02:30:57 +0000
Message-ID: <108984.c1397852172@nixpkgs.nixlore.dev>
In-Reply-To: <108984@nixpkgs.nixlore.dev>
References: <108984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108984#issuecomment-1397852172
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dhess: Yes.  If you copy the code from here:

https://github.com/NixOS/nixpkgs/blob/0cf78f562607f75256703af568814d3a62ded6de/pkgs/top-level/darwin-packages.nix#L215-L233

… then you can add in additional modules of your own
