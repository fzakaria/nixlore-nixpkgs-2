From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rstudio 2023 09 0 463
Date: Tue, 19 Sep 2023 22:32:52 +0000
Message-ID: <252047.c1726628408@nixpkgs.nixlore.dev>
In-Reply-To: <252047@nixpkgs.nixlore.dev>
References: <252047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252047#issuecomment-1726628408
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unless someone gets to it first, I'll open an issue later today on rstudio/rstudio to ask for a little help with Visual Mode. Hopefully we'll get some traction from the developer team. Can't hurt to ask.

This is not an upstream issue, we need knowledge of how node packages are managed in nixpkgs. We probably to run yarn manually rather than using `mkYarnModules`.
