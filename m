From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.builder: init
Date: Tue, 27 Dec 2022 02:17:01 +0000
Message-ID: <206951.c1365556713@nixpkgs.nixlore.dev>
In-Reply-To: <206951@nixpkgs.nixlore.dev>
References: <206951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206951#issuecomment-1365556713
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@raphaelr: Thank you!  I can reproduce now, too.  I think the reason I could not originally reproduce was that I was using `nix path-info --derivation` instead of `nix-instantiate`
