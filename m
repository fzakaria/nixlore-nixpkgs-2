From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: remove dead code
Date: Fri, 04 Jun 2021 12:43:50 +0000
Message-ID: <125649.c854692028@nixpkgs.nixlore.dev>
In-Reply-To: <125649@nixpkgs.nixlore.dev>
References: <125649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125649#issuecomment-854692028
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I see, it looks like the condition has been backwards this whole time, and that's why the 2.4 exclusion was added.
