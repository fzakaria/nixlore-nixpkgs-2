From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] task-spooler: init at 1.0.1
Date: Mon, 18 Jan 2021 11:32:23 +0000
Message-ID: <107381.c762189969@nixpkgs.nixlore.dev>
In-Reply-To: <107381@nixpkgs.nixlore.dev>
References: <107381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107381#issuecomment-762189969
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Task spooler exists in nixpkgs under 'ts'. Please rework this towards a
change that adds the "tsp" attribute, and does not add the debian renaming
patches to 'ts' but only to 'ts.tsp'.

On Mon, Jan 18, 2021 at 03:14:22AM -0800, Sandro wrote:
> @bjornfor please fix the eval error.
> 
> -- 
> You are receiving this because your review was requested.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/107381#issuecomment-762179864

-- 
(Escriu-me xifrat si saps PGP / Write ciphered if you know PGP)
PGP key 7CBD1DA5 - https://emailselfdefense.fsf.org/
