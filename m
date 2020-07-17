From: "ludovicc" <ludovicc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.get-graphql-schema: init at 2.1.2
Date: Fri, 17 Jul 2020 15:33:56 +0000
Message-ID: <93179.c660173544@nixpkgs.nixlore.dev>
In-Reply-To: <93179@nixpkgs.nixlore.dev>
References: <93179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93179#issuecomment-660173544
X-GitHub-Login: ludovicc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Reviewed points

- [x] module path fits the guidelines
- [x] module tests succeed on Darwin (build but not tests)
- [ ] options have appropriate types
- [ ] options have default
- [ ] options have example
- [ ] options have descriptions
- [x] No unneeded package is added to environment.systemPackages
- [ ] meta.maintainers is set
- [ ] module documentation is declared in meta.doc

##### Possible improvements

@Zimmi48 Please add yourself as maintainer for this package.

##### Comments
