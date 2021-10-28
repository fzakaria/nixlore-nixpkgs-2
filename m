From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maintainers: please don't push directly to master/release branches
Date: Thu, 28 Oct 2021 09:38:07 +0000
Message-ID: <118661.c953680632@nixpkgs.nixlore.dev>
In-Reply-To: <118661@nixpkgs.nixlore.dev>
References: <118661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118661#issuecomment-953680632
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In reality quite a few fixes get no review and get self-merged after some time (in days). And quite many reviews clearly do not involve understanding what's going on (for example, which files are generated here…) which is obviously not reviewers' fault because Nixpkgs has so many different things with specific problems and specific solutions. Trying to get more such reviews is a waste of reviewers' time in favour of formal goals.

(In any case I am not against what the bot currently tries to do, I came here to describe observations on how Github makes the bot's job harder in new ways)
