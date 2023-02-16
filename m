From: "SharzyL" <SharzyL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccal: init at 2.5.3
Date: Thu, 16 Feb 2023 12:46:02 +0000
Message-ID: <216604.c1433034453@nixpkgs.nixlore.dev>
In-Reply-To: <216604@nixpkgs.nixlore.dev>
References: <216604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216604#issuecomment-1433034453
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now switching to upstream `make install install-man`, and sets the PATH in `ccalpdf` via `makeWrapper`.
