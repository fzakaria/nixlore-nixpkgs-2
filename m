From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compiler-rt: Revert passing `COMPILER_RT_OS_DIR` and not symlinking libs
Date: Sun, 09 May 2021 22:56:33 +0000
Message-ID: <122399.c835922203@nixpkgs.nixlore.dev>
In-Reply-To: <122399@nixpkgs.nixlore.dev>
References: <122399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122399#issuecomment-835922203
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I kicked off a build locally to make sure this indeed fixes `useLLVM` cross compilation.
