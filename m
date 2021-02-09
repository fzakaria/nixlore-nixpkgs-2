From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox/wrapper: clean up plugin related code
Date: Tue, 09 Feb 2021 18:39:54 +0000
Message-ID: <112491.c776153450@nixpkgs.nixlore.dev>
In-Reply-To: <112491@nixpkgs.nixlore.dev>
References: <112491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112491#issuecomment-776153450
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe `lib.assertMsg` is what you want? https://github.com/NixOS/nixpkgs/blob/master/lib/asserts.nix#L21
