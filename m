From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cachix: Fix building on hydra and reenable
Date: Sat, 21 Nov 2020 18:28:22 +0000
Message-ID: <104503.c731617508@nixpkgs.nixlore.dev>
In-Reply-To: <104503@nixpkgs.nixlore.dev>
References: <104503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104503#issuecomment-731617508
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also be aware that @domenkozar is working on 8.10 support in this ~branch~ PR https://github.com/cachix/cachix/pull/331 I think his preferred approach is to fix it in upstream right away rather than risking doing more work by both patching & then fixing the upstream.
