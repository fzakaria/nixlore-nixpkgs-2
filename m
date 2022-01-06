From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netbsd: fixes for static Linux GLib
Date: Thu, 06 Jan 2022 00:51:23 +0000
Message-ID: <153615.c1006195949@nixpkgs.nixlore.dev>
In-Reply-To: <153615@nixpkgs.nixlore.dev>
References: <153615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153615#issuecomment-1006195949
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais `compatSetupHook` is a `nativeBuildInput`, but still getting propagated?
