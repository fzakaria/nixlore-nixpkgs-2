From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rstudio, rstudio-server: should they be able to knit markdown files out-of-the-box?
Date: Fri, 05 Aug 2022 00:02:21 +0000
Message-ID: <185048.c1205894565@nixpkgs.nixlore.dev>
In-Reply-To: <185048@nixpkgs.nixlore.dev>
References: <185048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185048#issuecomment-1205894565
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bit ambivalent about this one, lots of people are knitting but pandoc isn't something I'd generally want to bundle by default. The NixOS module could have a configuration option.
