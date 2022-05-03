From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Replace "rm" call with "git rm"
Date: Tue, 03 May 2022 17:01:39 +0000
Message-ID: <171389.c1116334532@nixpkgs.nixlore.dev>
In-Reply-To: <171389@nixpkgs.nixlore.dev>
References: <171389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171389#issuecomment-1116334532
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That seem to have the advantage that git stages it already, so we also don't have to add it.
