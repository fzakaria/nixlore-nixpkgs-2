From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ethq: init at 0.6.2
Date: Tue, 18 Apr 2023 18:21:17 +0000
Message-ID: <226397.c1513612177@nixpkgs.nixlore.dev>
In-Reply-To: <226397@nixpkgs.nixlore.dev>
References: <226397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226397#issuecomment-1513612177
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran it, seems to work.

Can I get you to add the `preInstall` and `postInstall` hooks to your installPhase?
