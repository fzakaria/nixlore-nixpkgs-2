From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] jax: init at 0.2.19, jaxlib: init at 0.1.71
Date: Fri, 20 Aug 2021 22:28:11 +0000
Message-ID: <134894.c902989276@nixpkgs.nixlore.dev>
In-Reply-To: <134894@nixpkgs.nixlore.dev>
References: <134894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134894#issuecomment-902989276
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Attempted to use `autoPatchelfHook` in the building of jaxlib in https://github.com/NixOS/nixpkgs/pull/134894/commits/59d6dd27b05d5376c450b37f797413067100ad90. Not sure that it's working however: https://discourse.nixos.org/t/autopatchelfhook-not-patching-all-dependencies/14634/2.

@SuperSandro2000 Thanks for reviewing! I'll start incorporating your suggestions once I can get it to build and pass tests!
