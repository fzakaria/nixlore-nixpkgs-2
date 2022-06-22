From: "elizagamedev" <elizagamedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omnisharp-roslyn-mono: init at 1.37.17
Date: Wed, 22 Jun 2022 07:18:45 +0000
Message-ID: <177962.c1162739862@nixpkgs.nixlore.dev>
In-Reply-To: <177962@nixpkgs.nixlore.dev>
References: <177962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177962#issuecomment-1162739862
X-GitHub-Login: elizagamedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, the rider plugin actually does generate working projects. I did test it before, but that was on an older version of omnisharp. I guess my issue all along was that I was using an old broken version that didn't work with anything.

Thank you for your help with figuring out this issue. It seems like most of the conventional wisdom I could find about this subject was just straight-up wrong. I'll close this issue now and incorporate the solution here into unity.el and probably write another blog post.
