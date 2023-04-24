From: "bertof" <bertof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xp-pen-deco-01-v2-driver: 3.2.3 -> 3.3.9
Date: Mon, 24 Apr 2023 11:12:28 +0000
Message-ID: <220911.c1519937348@nixpkgs.nixlore.dev>
In-Reply-To: <220911@nixpkgs.nixlore.dev>
References: <220911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220911#issuecomment-1519937348
X-GitHub-Login: bertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version provided by the manufacturer has changed to 3.2.4 between my commit and this merge.
The manufacturer website does not follow common software versioning practices, so we can only download the version they provide.
We have to rely on the hash to check the version, so I updated the derivation accordingly.
@NickCao should I open another pull request?
