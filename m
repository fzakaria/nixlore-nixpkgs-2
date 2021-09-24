From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't install vscode
Date: Fri, 24 Sep 2021 04:41:04 +0000
Message-ID: <138729.c926336594@nixpkgs.nixlore.dev>
In-Reply-To: <138729@nixpkgs.nixlore.dev>
References: <138729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138729#issuecomment-926336594
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The postpatch should be made linux only
Or investigate how the darwin src differs from the linux src and see if the same patches can be applied there
