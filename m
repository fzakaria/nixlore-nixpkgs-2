From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Git not found when trying to upgrade pubs
Date: Mon, 10 Aug 2020 22:26:33 +0000
Message-ID: <94663.c671620722@nixpkgs.nixlore.dev>
In-Reply-To: <94663@nixpkgs.nixlore.dev>
References: <94663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94663#issuecomment-671620722
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you do remove the git tests as I described, there's probably no longer any need to add `git` to `checkInputs`.
