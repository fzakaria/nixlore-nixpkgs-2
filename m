From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Collision between nbclient and jupyter_client
Date: Mon, 15 Nov 2021 11:59:16 +0000
Message-ID: <145968.c968839152@nixpkgs.nixlore.dev>
In-Reply-To: <145968@nixpkgs.nixlore.dev>
References: <145968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145968#issuecomment-968839152
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reopening, as `python3.withPackages` is inside Nixpkgs. I'm somewhat surprised that it doesn't `ignoreCollisions`.
