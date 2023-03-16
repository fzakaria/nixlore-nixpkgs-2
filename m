From: "levito" <levito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tt-rss-theme-feedly: 3.1.0 -> 4.1.0
Date: Thu, 16 Mar 2023 22:40:50 +0000
Message-ID: <220637.c1472857174@nixpkgs.nixlore.dev>
In-Reply-To: <220637@nixpkgs.nixlore.dev>
References: <220637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220637#issuecomment-1472857174
X-GitHub-Login: levito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, this PR will need a couple of changes:
- as of v4.0.0, please use the `dist` branch which contains the compiled theme (and nothing more). `master` is not updated anymore, `main` now only holds the source files.
- also, the license changed from WTFPL to MIT

Cheers!
