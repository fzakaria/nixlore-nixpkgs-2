From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] discourse: 2.9.0.beta4 -> 2.9.0.beta9
Date: Thu, 11 Aug 2022 16:24:20 +0000
Message-ID: <185820.c1212210802@nixpkgs.nixlore.dev>
In-Reply-To: <185820@nixpkgs.nixlore.dev>
References: <185820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185820#issuecomment-1212210802
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, great! Maybe we should just include the whole `javascripts` folder to be on the safe side? That way we catch any future generated artifacts as well. I'll push a fix-up that does this, which seems to work just fine to me.
