From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blueprint-compiler: python3 should be nativeBuildInputs (cross fix)
Date: Sat, 29 Oct 2022 17:45:18 +0000
Message-ID: <198502.c1295915653@nixpkgs.nixlore.dev>
In-Reply-To: <198502@nixpkgs.nixlore.dev>
References: <198502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198502#issuecomment-1295915653
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm I'm not actually convinced this is a correct fix actually, I might have been fooled by a package depending on a wrongly targeted version of this compiler. I'll triple check and set as draft for now.
