From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should dart and cache be made available when installing Flutter?
Date: Tue, 22 Sep 2020 12:42:26 +0000
Message-ID: <98405.c696695529@nixpkgs.nixlore.dev>
In-Reply-To: <98405@nixpkgs.nixlore.dev>
References: <98405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98405#issuecomment-696695529
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, maybe flutter recent releases changed the binary path from flutter sdk, currently lsp-dart uses `bin/flutter`.
But you can open a lsp-dart issue to track it there :)
