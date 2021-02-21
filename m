From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Syncthing relies on insecure version of go
Date: Sun, 21 Feb 2021 18:39:18 +0000
Message-ID: <113906.c782904506@nixpkgs.nixlore.dev>
In-Reply-To: <113906@nixpkgs.nixlore.dev>
References: <113906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113906#issuecomment-782904506
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO it was correct to update the go version as soon as it got unsupported. I would assume that security tests are not done against EOL versions as much as against supported versions.
