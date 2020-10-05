From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsboat: 2.20.1 -> 2.21
Date: Mon, 05 Oct 2020 12:35:25 +0000
Message-ID: <98471.c703602671@nixpkgs.nixlore.dev>
In-Reply-To: <98471@nixpkgs.nixlore.dev>
References: <98471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98471#issuecomment-703602671
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `-Wno-error=format-security` flag not needed anymore on darwin. Can be removed with next update.
