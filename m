From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Postman doesn't launch after login
Date: Thu, 21 Sep 2023 07:54:25 +0000
Message-ID: <254325.c1729044192@nixpkgs.nixlore.dev>
In-Reply-To: <254325@nixpkgs.nixlore.dev>
References: <254325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254325#issuecomment-1729044192
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have to allow insecure packages to run `openssl_1_1`. Why doesn't Postman upgrade its requirements?
Ref: https://www.openssl.org/blog/blog/2023/03/28/1.1.1-EOL/

Using `openssl` version 3.0.1 works just fine.
