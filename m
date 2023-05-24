From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.bindgenHook: use the correct Libsystem on the 11.0 SDK
Date: Wed, 24 May 2023 12:21:54 +0000
Message-ID: <233815.c1561023493@nixpkgs.nixlore.dev>
In-Reply-To: <233815@nixpkgs.nixlore.dev>
References: <233815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233815#issuecomment-1561023493
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice! I'll check if `killport` can migrate to `rustPlatform.bindgenHook`.

EDIT: It works!
