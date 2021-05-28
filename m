From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add himalaya Vim plugin
Date: Fri, 28 May 2021 08:34:52 +0000
Message-ID: <124512.c850251715@nixpkgs.nixlore.dev>
In-Reply-To: <124512@nixpkgs.nixlore.dev>
References: <124512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124512#issuecomment-850251715
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This version works and builds for me, but without committing a bunch of stuff upstream, changing the executable check to `if v:false` is pretty hacky to say the least.
