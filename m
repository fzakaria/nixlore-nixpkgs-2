From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gupnp-igd: disable tests
Date: Wed, 28 Apr 2021 17:41:19 +0000
Message-ID: <121051.c828648606@nixpkgs.nixlore.dev>
In-Reply-To: <121051@nixpkgs.nixlore.dev>
References: <121051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121051#issuecomment-828648606
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would just a comment on its own work for you?  We could have `# doCheck = true;` below to show what it was referring to.  I don't like manually re-applying defaults.
