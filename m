From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vector: add module
Date: Mon, 30 Nov 2020 03:05:43 +0000
Message-ID: <103393.c735518435@nixpkgs.nixlore.dev>
In-Reply-To: <103393@nixpkgs.nixlore.dev>
References: <103393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103393#issuecomment-735518435
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thoughtpolice I added a file sink test.
I based the script based on rsyslogd that @aanderse did.
About adding a maintainer, I didn't know If I should add myself as a maintainer in the same PR. So I put you as a first step.
I've never been a maintainer of nixpkgs, so I thought, adding myself as a maintainer would have to be a separate PR.

Of course if you have other tests in mind, let me know and I can try to create scenarii for them. I couldn't think of something other than the file sink.
