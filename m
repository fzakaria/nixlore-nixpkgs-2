From: "angaz" <angaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golangci-lint: use go 1.21 for build
Date: Thu, 12 Oct 2023 18:02:33 +0000
Message-ID: <260057.c1760111655@nixpkgs.nixlore.dev>
In-Reply-To: <260057@nixpkgs.nixlore.dev>
References: <260057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260057#issuecomment-1760111655
X-GitHub-Login: angaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a feeling the same has to be done with `gopls`. It doesn't recognize `max` as a function.
