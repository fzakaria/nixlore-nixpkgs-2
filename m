From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update JAX and fix aarch64-darwin build
Date: Thu, 16 Mar 2023 21:09:17 +0000
Message-ID: <219778.c1472743265@nixpkgs.nixlore.dev>
In-Reply-To: <219778@nixpkgs.nixlore.dev>
References: <219778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219778#issuecomment-1472743265
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You mean as opposed to calling `bazel fetch`? Yeah the repos it downloads don't always match what you need for the build.
