From: "JJJollyjim" <JJJollyjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.requests-toolbelt fails tests: expired certificate
Date: Tue, 30 Nov 2021 07:22:27 +0000
Message-ID: <147776.c982353774@nixpkgs.nixlore.dev>
In-Reply-To: <147776@nixpkgs.nixlore.dev>
References: <147776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147776#issuecomment-982353774
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An issue exists upstream, and has been ignored: https://github.com/requests/toolbelt/issues/306

Will open a pr now to disable doCheck
