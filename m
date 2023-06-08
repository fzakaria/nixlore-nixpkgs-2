From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erg: init at 0.6.13
Date: Thu, 08 Jun 2023 14:37:11 +0000
Message-ID: <236563.c1582710310@nixpkgs.nixlore.dev>
In-Reply-To: <236563@nixpkgs.nixlore.dev>
References: <236563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236563#issuecomment-1582710310
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both compiler and repl needed to pass to python3 to run.
Should python3 be included in the wrapProgram? Or should we install it as an external dependency?
