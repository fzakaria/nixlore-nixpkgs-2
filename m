From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [invalid] Update default gcc from 10 to 11
Date: Sun, 31 Oct 2021 12:25:16 +0000
Message-ID: <143950.c955690620@nixpkgs.nixlore.dev>
In-Reply-To: <143950@nixpkgs.nixlore.dev>
References: <143950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143950#issuecomment-955690620
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As an outside observer It's not clear to me how maintainers are communicated in this case if not through issues.

Usually that's something taken care of by the person who takes care of the bump. (Edit: or if you're talking about reviews, that's what ofborg does).

> My worry to dump everything into one issue is that it would require a few hundreds of packages to update. Sounds like is would generate too many issue updates for everyone involved (I assume once user is tagged on the issue they get all the updates from it).

Why even dump this into an issue if we can use Hydra for this?
