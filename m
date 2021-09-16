From: "x3rAx" <x3rAx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ksnip: init at 1.9.1
Date: Thu, 16 Sep 2021 22:21:30 +0000
Message-ID: <138064.c921298989@nixpkgs.nixlore.dev>
In-Reply-To: <138064@nixpkgs.nixlore.dev>
References: <138064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138064#issuecomment-921298989
X-GitHub-Login: x3rAx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why are we not wrapping the programs?

@SuperSandro2000 This is actually one of my questions I had above. The app runs fine, at least *on my machine it works*™️. But I would expect it to not run properly when wrapping was necessary.

Is it just good practice to wrap qt apps because it does not hurt and may prevent failures in the future?
