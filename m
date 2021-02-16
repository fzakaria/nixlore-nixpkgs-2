From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: use nodejs v12
Date: Tue, 16 Feb 2021 16:56:55 +0000
Message-ID: <113270.c779971342@nixpkgs.nixlore.dev>
In-Reply-To: <113270@nixpkgs.nixlore.dev>
References: <113270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113270#issuecomment-779971342
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forgot, that `ExecStart` can't be an relative path. Just fixed that with a force-push.
