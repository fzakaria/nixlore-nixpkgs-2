From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support: Use response-expanded params in pie test
Date: Fri, 23 Jun 2023 09:59:51 +0000
Message-ID: <239331.c1604038521@nixpkgs.nixlore.dev>
In-Reply-To: <239331@nixpkgs.nixlore.dev>
References: <239331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239331#issuecomment-1604038521
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please note that since this causes a full rebuild, I don't know how to do a reasonably complete test of it, though I have reason to believe from the source code and manual piecewise testing that this is correct (famous last words). I'd appreciate some help if there is some infrastructure this can be thrown at to test for correctness.
