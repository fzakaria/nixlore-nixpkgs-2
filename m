From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.extensions.snuffleupagus: init at 0.7.0
Date: Mon, 26 Apr 2021 08:56:42 +0000
Message-ID: <120699.c826647366@nixpkgs.nixlore.dev>
In-Reply-To: <120699@nixpkgs.nixlore.dev>
References: <120699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120699#issuecomment-826647366
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to fix the older php versions but the `php80` version still fails here:
https://github.com/jvoisin/snuffleupagus/blob/654552c14ba8c98a244f82f9b8f1225a68526efb/src/php_snuffleupagus.h#L59
I'm not sure what to do about it..
