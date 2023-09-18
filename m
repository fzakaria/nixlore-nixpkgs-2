From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: php.composer (with xml extension)
Date: Mon, 18 Sep 2023 10:55:34 +0000
Message-ID: <255860.c1723175649@nixpkgs.nixlore.dev>
In-Reply-To: <255860@nixpkgs.nixlore.dev>
References: <255860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255860#issuecomment-1723175649
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`xml` is already loaded by default so there's no need to enable it.
