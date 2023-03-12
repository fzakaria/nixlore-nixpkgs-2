From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCL segfaults on errors
Date: Sun, 12 Mar 2023 15:35:27 +0000
Message-ID: <220836.c1465229655@nixpkgs.nixlore.dev>
In-Reply-To: <220836@nixpkgs.nixlore.dev>
References: <220836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220836#issuecomment-1465229655
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got it to work with `hardeningDisable = [ "all" ];`
