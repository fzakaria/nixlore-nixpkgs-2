From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diffsitter: init at 0.7.1
Date: Mon, 08 Aug 2022 18:01:26 +0000
Message-ID: <130835.c1208437839@nixpkgs.nixlore.dev>
In-Reply-To: <130835@nixpkgs.nixlore.dev>
References: <130835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130835#issuecomment-1208437839
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm checking if I can `ln` the grammars with a loop and add them to the lib path.

EDIT: working on something based on `tree-sitter.withPlugins`.
