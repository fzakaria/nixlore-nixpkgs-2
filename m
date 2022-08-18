From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rPackages.ExomeDepth 1.1.15 : error: expected ';' before 'extern' in mathcalls.h
Date: Thu, 18 Aug 2022 06:48:54 +0000
Message-ID: <187113.c1219100949@nixpkgs.nixlore.dev>
In-Reply-To: <187113@nixpkgs.nixlore.dev>
References: <187113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187113#issuecomment-1219100949
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is working in 22.05 so something in the toolchain has changed. Should be able to bisect this and figure it out.
