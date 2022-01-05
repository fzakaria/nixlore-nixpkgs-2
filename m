From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers: disable CGO, set ldflags
Date: Wed, 05 Jan 2022 00:55:28 +0000
Message-ID: <153345.c1005290720@nixpkgs.nixlore.dev>
In-Reply-To: <153345@nixpkgs.nixlore.dev>
References: <153345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153345#issuecomment-1005290720
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce an error with `nixpkgs-review` + `terraform_plugins_test`.

@ofborg build terraform_plugins_test
