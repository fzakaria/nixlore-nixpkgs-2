From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] hip: init at 4.3.1
Date: Thu, 02 Sep 2021 18:08:18 +0000
Message-ID: <136445.c911934208@nixpkgs.nixlore.dev>
In-Reply-To: <136445@nixpkgs.nixlore.dev>
References: <136445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136445#issuecomment-911934208
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Great to see this! Why version 4.0.0? It looks like the ROCm llvm here is at 4.1, and the nixos-rocm overlay is at 4.3.

Just because it's a 1-1 transplant from the code in `nixos-rocm`. I'm going to bump the versions now that I got the baseline working :)
