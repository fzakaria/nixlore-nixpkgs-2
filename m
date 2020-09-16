From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.topydo: Don't fail build on tests
Date: Wed, 16 Sep 2020 20:31:05 +0000
Message-ID: <98110.c693648797@nixpkgs.nixlore.dev>
In-Reply-To: <98110@nixpkgs.nixlore.dev>
References: <98110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98110#issuecomment-693648797
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're going to disable tests could you add a `pythonImportsCheck` to this package, so it's not completely unchecked?
