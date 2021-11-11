From: "sagikazarmark" <sagikazarmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reveal-md: init at 5.2.0
Date: Thu, 11 Nov 2021 10:48:20 +0000
Message-ID: <144918.c966199330@nixpkgs.nixlore.dev>
In-Reply-To: <144918@nixpkgs.nixlore.dev>
References: <144918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144918#issuecomment-966199330
X-GitHub-Login: sagikazarmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer interesting, thanks for pointing that out.

I looked at other examples and went with an existing solution that the mermaid-js package uses as well.
Chromium is not supported on Darwin, so I disabled downloading on every other platform.

Let me know if it's not the right solution.

Thanks again!
