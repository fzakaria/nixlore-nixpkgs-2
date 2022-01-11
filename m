From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia support in both docker and podman seems to be broken
Date: Tue, 11 Jan 2022 12:09:04 +0000
Message-ID: <136920.c1009903073@nixpkgs.nixlore.dev>
In-Reply-To: <136920@nixpkgs.nixlore.dev>
References: <136920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136920#issuecomment-1009903073
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having the same problem. To add on this, using `nvidia-docker` instead of `docker` makes no difference whatsoever, it fails with the same error.
