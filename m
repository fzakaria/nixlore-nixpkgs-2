From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Desktop menu entries are missing from many desktop applications
Date: Mon, 12 Feb 2024 23:19:20 +0000
Message-ID: <111467.c1939769591@nixpkgs.nixlore.dev>
In-Reply-To: <111467@nixpkgs.nixlore.dev>
References: <111467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111467#issuecomment-1939769591
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for root-permissions we could use something like `pkexec`?

or maybe we have `security.sudo.extraRules` for this?

both do not feel perfect.
