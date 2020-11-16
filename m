From: "phile314" <phile314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 85: cloud-init-0.7.9: 3 advisories [7.1]
Date: Mon, 16 Nov 2020 07:35:10 +0000
Message-ID: <90759.c727794369@nixpkgs.nixlore.dev>
In-Reply-To: <90759@nixpkgs.nixlore.dev>
References: <90759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90759#issuecomment-727794369
X-GitHub-Login: phile314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am no longer using cloud-init myself, so I am not sure what the impact of an upgrade would be. At a quick glance, it looks like between 0.7.9 and 20.3 there are ~1200 commits. This sounds like rather a lot. I guess back-porting version 20.3 is the simplest solution.
