From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yunfaavatar: init at 0.2.0
Date: Mon, 16 Oct 2023 19:53:58 +0000
Message-ID: <255688.c1765173619@nixpkgs.nixlore.dev>
In-Reply-To: <255688@nixpkgs.nixlore.dev>
References: <255688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255688#issuecomment-1765173619
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You might want to put that stuff into `$out/lib` then, and please make sure the package actually works this time - or, even better, add a simple test so it keeps being checked in the future.
