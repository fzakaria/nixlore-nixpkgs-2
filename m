From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rstudio 2023 09 0 463
Date: Mon, 18 Sep 2023 22:53:22 +0000
Message-ID: <252047.r1631020673@nixpkgs.nixlore.dev>
In-Reply-To: <252047@nixpkgs.nixlore.dev>
References: <252047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252047#pullrequestreview-1631020673
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Couple more things:

1. The changes to rstudioWrapper are formatting, please revert this file.
2. The file names for the patches no-longer reflect their function. Can you rename them more accurately?

On the panmirror issues: I'm inclined to strip all this out and accept visual mode will be broken for the moment. What do you think?
