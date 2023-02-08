From: "asininemonkey" <asininemonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: podman: missing 'newuidmap' dependency
Date: Wed, 08 Feb 2023 18:32:17 +0000
Message-ID: <215332.c1423066292@nixpkgs.nixlore.dev>
In-Reply-To: <215332@nixpkgs.nixlore.dev>
References: <215332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215332#issuecomment-1423066292
X-GitHub-Login: asininemonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to close this issue as I'm not able to consistently get Podman to run as expected. Will revisit this once `podman-compose` gets an update to `1.0.4` with support for `--env-file` which my existing `docker-compose` stack currently requires.
