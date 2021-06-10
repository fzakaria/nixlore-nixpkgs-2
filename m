From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mininet: 2.3.0d6 -> 2.3.0
Date: Thu, 10 Jun 2021 12:57:05 +0000
Message-ID: <126470.c858598595@nixpkgs.nixlore.dev>
In-Reply-To: <126470@nixpkgs.nixlore.dev>
References: <126470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126470#issuecomment-858598595
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've moved help2man to nativeBuildInputs but which is actually necessary at runtime and it's probably true for other packages so that check may need to be removed.
