From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-toml: init at 1.8.0
Date: Mon, 08 Jun 2020 00:30:02 +0000
Message-ID: <89706.c640303887@nixpkgs.nixlore.dev>
In-Reply-To: <89706@nixpkgs.nixlore.dev>
References: <89706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89706#issuecomment-640303887
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>why not use buildGoModule?

no special reason, I'm just inclined to use buildGoPackage when upstream vendorizes its dependencies
