From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: apply RFC0042 and harden the service
Date: Fri, 03 Jul 2020 00:36:20 +0000
Message-ID: <92106.r442084490@nixpkgs.nixlore.dev>
In-Reply-To: <92106@nixpkgs.nixlore.dev>
References: <92106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92106#pullrequestreview-442084490
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My comments are mostly just questions that I'm too lazy to lookup myself...

This looks nice. I have thought this module needs some work for some time now, I'm happy to see it move in this direction. Thanks for your work.

Another problem is that I'm sure a number of users run this as their own user account which is not a good thing. Unrelated to this PR though.
