From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crowdsec: init at 1.4.2
Date: Wed, 30 Nov 2022 20:41:39 +0000
Message-ID: <203794.c1332712860@nixpkgs.nixlore.dev>
In-Reply-To: <203794@nixpkgs.nixlore.dev>
References: <203794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203794#issuecomment-1332712860
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this change attempts to only package the binaries, there is no effort made to create nixos modules. that can be completed as a later change.

can you clarify what if anything is not working, preferably in a way that I can reproduce it locally? alternatively, can you clarify what you mean by bouncers?
