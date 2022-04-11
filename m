From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.openswoole: init at 4.11.1
Date: Mon, 11 Apr 2022 16:43:21 +0000
Message-ID: <168149.c1095289695@nixpkgs.nixlore.dev>
In-Reply-To: <168149@nixpkgs.nixlore.dev>
References: <168149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168149#issuecomment-1095289695
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So... this extension doesn't actually build on any of the supported PHP versions. I see no reason to merge a broken package.

Has this been tested without sandboxing or something like that?
