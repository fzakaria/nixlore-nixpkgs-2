From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Builds using Go from nixpkgs are not bitwise identical to builds using official Go releases
Date: Tue, 01 Jun 2021 15:26:52 +0000
Message-ID: <125198.c852217709@nixpkgs.nixlore.dev>
In-Reply-To: <125198@nixpkgs.nixlore.dev>
References: <125198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125198#issuecomment-852217709
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the best course would be to leave go1.16 in nixpkgs as is and instead start using the official builds for the upcoming go1.17 release.
