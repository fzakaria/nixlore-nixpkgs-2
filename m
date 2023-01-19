From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] findex: init at 0.7.1
Date: Thu, 19 Jan 2023 18:58:25 +0000
Message-ID: <211336.c1397460569@nixpkgs.nixlore.dev>
In-Reply-To: <211336@nixpkgs.nixlore.dev>
References: <211336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211336#issuecomment-1397460569
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> not exactly sure how to do that
You probably want to do something like ``git reset HEAD~4``, then commit again in the right order and by splitting the commits like explained, then push again using ``git push --force``
