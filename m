From: "kaliumxyz" <kaliumxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] micropro: init at 0.4
Date: Fri, 12 Jun 2020 07:35:29 +0000
Message-ID: <89689.c643120768@nixpkgs.nixlore.dev>
In-Reply-To: <89689@nixpkgs.nixlore.dev>
References: <89689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89689#issuecomment-643120768
X-GitHub-Login: kaliumxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we can go back to patching out the version information and just showing blanks on `-V`, setting it to anything else relevant, or manually setting it for every update (unless there is some other way we can get the information of the current commit?).
