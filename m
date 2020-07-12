From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-agent: init at 0.1.3
Date: Sun, 12 Jul 2020 12:03:13 +0000
Message-ID: <92936.r446871500@nixpkgs.nixlore.dev>
In-Reply-To: <92936@nixpkgs.nixlore.dev>
References: <92936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92936#pullrequestreview-446871500
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the code! I don't think we should reinvent yet another pinentry selection, so we should just reuse the one from the gnupg module for the time being.
