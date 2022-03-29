From: "lockejan" <lockejan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clojure-lsp fails to build on darwin
Date: Tue, 29 Mar 2022 15:28:29 +0000
Message-ID: <166267.c1082018393@nixpkgs.nixlore.dev>
In-Reply-To: <166267@nixpkgs.nixlore.dev>
References: <166267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166267#issuecomment-1082018393
X-GitHub-Login: lockejan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, seems to be under darwin only. 
The issue has been introduced with the last version bump. 
At least I can confirm that clojure-lsp is broken under darwin since then.
