From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: make the build reproducible
Date: Sun, 01 Jan 2023 16:23:00 +0000
Message-ID: <208103.r1233441359@nixpkgs.nixlore.dev>
In-Reply-To: <208103@nixpkgs.nixlore.dev>
References: <208103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208103#pullrequestreview-1233441359
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

sqlite seems to be failing for unrelated reasons (maybe it's just flaky)
vimacs is already broken on darwin
neovim tests seems to have issues on master too

Reviewed-by: figsoda <figsoda@users.noreply.github.com>
