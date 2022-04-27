From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] config.strictDepsByDefault: init option
Date: Wed, 27 Apr 2022 15:10:24 +0000
Message-ID: <170638.c1111121773@nixpkgs.nixlore.dev>
In-Reply-To: <170638@nixpkgs.nixlore.dev>
References: <170638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170638#issuecomment-1111121773
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somehow I really thought this already existed. I think this is useful to have to reduce the pain on the 'flag day' when we enable strictDeps by default (which would be really good to do).

Note that some hooks don't work with strictDeps, IIRC (needs reference to issue). So there may be some things to resolve.
