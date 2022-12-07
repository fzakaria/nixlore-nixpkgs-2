From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-runner: working directory out of memory
Date: Wed, 07 Dec 2022 22:23:46 +0000
Message-ID: <204503.c1341671956@nixpkgs.nixlore.dev>
In-Reply-To: <204503@nixpkgs.nixlore.dev>
References: <204503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204503#issuecomment-1341671956
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess standard installs avoid this by using the `/home` directory. Maybe we should just document how increase size instead of adding another option?
