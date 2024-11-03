From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: some PRs made by backport action aren't checked automatically
Date: Sun, 03 Nov 2024 02:51:45 +0000
Message-ID: <148482.c2453271635@nixpkgs.nixlore.dev>
In-Reply-To: <148482@nixpkgs.nixlore.dev>
References: <148482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148482#issuecomment-2453271635
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, in case of backport PRs, Ofborg will still try to eval it, but it takes time find the PR and start for some reason.
