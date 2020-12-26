From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vtk: clean up / reduce code repetition
Date: Sat, 26 Dec 2020 14:26:50 +0000
Message-ID: <107617.c751361371@nixpkgs.nixlore.dev>
In-Reply-To: <107617@nixpkgs.nixlore.dev>
References: <107617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107617#issuecomment-751361371
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@prusnak only that that's no change from before (which in turn might be because vtk 8 didn't build with python 3 prior to this PR). I do want to clean that up and see if I can update all the dependents to vtk 9 once this is merged.
