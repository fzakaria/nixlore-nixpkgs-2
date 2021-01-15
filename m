From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.criticality-score: init at 1.0.7
Date: Fri, 15 Jan 2021 10:13:22 +0000
Message-ID: <108794.c760802104@nixpkgs.nixlore.dev>
In-Reply-To: <108794@nixpkgs.nixlore.dev>
References: <108794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108794#issuecomment-760802104
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The bump was required to make this run, but also has some downstream packages so I split it off into an own PR.

Fine for me.

Can you please add disableCheck for criticality_score because there are not tests to run.

Also I merged the blocking PR.
