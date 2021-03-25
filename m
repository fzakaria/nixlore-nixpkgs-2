From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: 1.1.1j -> 1.1.1k
Date: Thu, 25 Mar 2021 13:53:23 +0000
Message-ID: <117588.c806789806@nixpkgs.nixlore.dev>
In-Reply-To: <117588@nixpkgs.nixlore.dev>
References: <117588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117588#issuecomment-806789806
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW Yes this is a mass rebuild, however this is part of why we have staging: so critical fixes like this PR can go right to master and have a rapid turnaround in Hydra due to a clean master branch.
