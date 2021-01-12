From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: document adminpassFile permissions
Date: Tue, 12 Jan 2021 20:53:14 +0000
Message-ID: <109144.c758972343@nixpkgs.nixlore.dev>
In-Reply-To: <109144@nixpkgs.nixlore.dev>
References: <109144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109144#issuecomment-758972343
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of this documentation change we might consider fixing the problem instead via [LoadCredential](https://www.freedesktop.org/software/systemd/man/systemd.exec.html#Credentials1).
