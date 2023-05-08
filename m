From: "Dettorer" <Dettorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.{anki,aqt}: init at 2.1.63
Date: Mon, 08 May 2023 16:26:21 +0000
Message-ID: <230705.c1538687962@nixpkgs.nixlore.dev>
In-Reply-To: <230705@nixpkgs.nixlore.dev>
References: <230705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230705#issuecomment-1538687962
X-GitHub-Login: Dettorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review didn't build the Python 3.9 version of the modules (which is the recommended version upstream) but I did it locally. I also successfully built the tests for all three Python versions (3.9, 3.10 and 3.11).
