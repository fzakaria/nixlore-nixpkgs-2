From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openssl_3_1: init at 3.1.3
Date: Wed, 18 Oct 2023 08:55:55 +0000
Message-ID: <244893.c1767995176@nixpkgs.nixlore.dev>
In-Reply-To: <244893@nixpkgs.nixlore.dev>
References: <244893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244893#issuecomment-1767995176
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @alyssais Going back to what was discussed here, are you okay with this reason for having a non-default 3.1 ?

Yeah, that's fine.  It means that the OpenSSL maintainers have broken their compatibility promise for 3.x, but there's nothing we can do about that.
