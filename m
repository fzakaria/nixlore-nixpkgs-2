From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.siuba: init at 0.4.2
Date: Thu, 12 Jan 2023 14:17:47 +0000
Message-ID: <210154.c1380421419@nixpkgs.nixlore.dev>
In-Reply-To: <210154@nixpkgs.nixlore.dev>
References: <210154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210154#issuecomment-1380421419
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason you mention sounds like it's the real issue. The python path in the review shell is configured for 3.9, importing the module with 3.9 works just fine for me.
