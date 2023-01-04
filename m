From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdist: init at 7.0.0
Date: Wed, 04 Jan 2023 22:30:36 +0000
Message-ID: <209076.c1371504001@nixpkgs.nixlore.dev>
In-Reply-To: <209076@nixpkgs.nixlore.dev>
References: <209076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209076#issuecomment-1371504001
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I addressed all comments. Integration library is still experimental, according to upstream:

> WARNING: cdist integration helper functions are not yet stable!

So I'd rather not split binary and library until somebody comes and say that he wants it.
