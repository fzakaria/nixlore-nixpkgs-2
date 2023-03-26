From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.Plack: add patch to avoid DES encrypted passwords in tests
Date: Sun, 26 Mar 2023 00:54:40 +0000
Message-ID: <223138.c1483960514@nixpkgs.nixlore.dev>
In-Reply-To: <223138@nixpkgs.nixlore.dev>
References: <223138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223138#issuecomment-1483960514
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replacing it with a bcrypt hash is fine with me.
