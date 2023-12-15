From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] input-leap: update to edaa634
Date: Fri, 15 Dec 2023 18:58:15 +0000
Message-ID: <260026.c1858352819@nixpkgs.nixlore.dev>
In-Reply-To: <260026@nixpkgs.nixlore.dev>
References: <260026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260026#issuecomment-1858352819
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, it works now. I realised what I was doing wrong. I think we should look into targeting `x86_64-darwin` soon - then maybe long-term, `aarch64-*` targeting once Input Leap is ready.
