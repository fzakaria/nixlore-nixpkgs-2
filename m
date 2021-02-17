From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation of "Specifying Dependencies" could be better
Date: Wed, 17 Feb 2021 06:19:13 +0000
Message-ID: <89389.c780331252@nixpkgs.nixlore.dev>
In-Reply-To: <89389@nixpkgs.nixlore.dev>
References: <89389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89389#issuecomment-780331252
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still important to me. I recently did a PR (#108022) to address `cmake` being in `buildInputs`, however there are a lot more packages with dependencies in the wrong places.

When figuring out cross-compilation terminology, the Specifying Dependencies section in the manual wasn't enlightening either.
