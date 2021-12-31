From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnu-shepherd: init at 0.8.1
Date: Fri, 31 Dec 2021 19:52:51 +0000
Message-ID: <152982.c1003442645@nixpkgs.nixlore.dev>
In-Reply-To: <152982@nixpkgs.nixlore.dev>
References: <152982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152982#issuecomment-1003442645
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `reboot`, `halt` and `shutdown` commands are a bit pointless, as long as you don't have it running as system manager though.
