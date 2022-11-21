From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mastodon: Automatic db backup service
Date: Mon, 21 Nov 2022 15:28:14 +0000
Message-ID: <202180.c1322235684@nixpkgs.nixlore.dev>
In-Reply-To: <202180@nixpkgs.nixlore.dev>
References: <202180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202180#issuecomment-1322235684
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can create a folder using systemd-tmpfiles:

Why would we want to put the backups in a temporary directory?
