From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pygments: set mainProgram
Date: Fri, 24 Mar 2023 10:56:11 +0000
Message-ID: <222340.c1482612747@nixpkgs.nixlore.dev>
In-Reply-To: <222340@nixpkgs.nixlore.dev>
References: <222340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222340#issuecomment-1482612747
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additional question: what is the policy on adding a top-level attribute `pygmentize = with python3Packages; toPythonApplication pygments`?
