From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] n98-magerun: init at 2.3.0, n98-magerun2: init at 6.1.1
Date: Mon, 23 Jan 2023 20:23:13 +0000
Message-ID: <212296.c1400931161@nixpkgs.nixlore.dev>
In-Reply-To: <212296@nixpkgs.nixlore.dev>
References: <212296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212296#issuecomment-1400931161
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, this is not dead, the file is at the right place (in `misc/tools`).

What's left to do in here is:

1. Copy paste the content of the original file
2. Rewrite your commit log into: `magerun: init at 2.3.0`
3. As soon as there is a better phar building workflow (when https://github.com/netz98/n98-magerun2/issues/1098 is done) , we should update in Nix.
