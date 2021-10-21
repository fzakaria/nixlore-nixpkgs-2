From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage2: use atomic bind mounts
Date: Thu, 21 Oct 2021 12:59:39 +0000
Message-ID: <142412.c948590953@nixpkgs.nixlore.dev>
In-Reply-To: <142412@nixpkgs.nixlore.dev>
References: <142412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142412#issuecomment-948590953
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw nspawn instances without full access to the host's /nix/store is something I hacked together within https://github.com/NixOS/nixpkgs/pull/140669
