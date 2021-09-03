From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libredirect: Fix redirects not working for subprocesses
Date: Fri, 03 Sep 2021 15:06:50 +0000
Message-ID: <124157.c912608013@nixpkgs.nixlore.dev>
In-Reply-To: <124157@nixpkgs.nixlore.dev>
References: <124157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124157#issuecomment-912608013
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 I run into the same issue that `libredirect`wasn't working in `cargo test`. This MR fixes the issue.

@jtojnar @edolstra Is there anything that prevents this from being merged?
