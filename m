From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qc: 0.4.0 -> 0.5.0
Date: Sun, 25 Jun 2023 10:11:29 +0000
Message-ID: <238773.c1606005918@nixpkgs.nixlore.dev>
In-Reply-To: <238773@nixpkgs.nixlore.dev>
References: <238773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238773#issuecomment-1606005918
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbek When I build the changes in this PR, the shell completion directories get created in `qc/share/` but the completion files seem to be empty.
@Janik-Haag Can you check whether that is how it's supposed to be? I've never worked on shell completion for nixpkgs
