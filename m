From: "qaristote" <qaristote@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pythonPackages.docutils` build fails with `Package 'docutils' requires a different Python: 2.7.18 not in '>=3.7'`
Date: Thu, 01 Sep 2022 14:38:52 +0000
Message-ID: <189003.c1234375164@nixpkgs.nixlore.dev>
In-Reply-To: <189003@nixpkgs.nixlore.dev>
References: <189003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189003#issuecomment-1234375164
X-GitHub-Login: qaristote
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed my bad, I had forgotten that `pythonPackages` referred to python 2.7.
