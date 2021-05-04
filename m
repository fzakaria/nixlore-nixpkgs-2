From: "MrMebelMan" <MrMebelMan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ORY Kratos: init at v0.6.0-alpha.1
Date: Tue, 04 May 2021 15:27:07 +0000
Message-ID: <121706.c832030537@nixpkgs.nixlore.dev>
In-Reply-To: <121706@nixpkgs.nixlore.dev>
References: <121706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121706#issuecomment-832030537
X-GitHub-Login: MrMebelMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's one problem that I'm not sure how to fix:
In test phase I get the following error:
```
running tests
/nix/store/xxxxxxxxx-stdenv-linux/setup: line 1311: getGoDirs: command not found
```
