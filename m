From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscad: retry parallel building
Date: Sat, 12 Feb 2022 20:55:35 +0000
Message-ID: <159646.c1037472741@nixpkgs.nixlore.dev>
In-Reply-To: <159646@nixpkgs.nixlore.dev>
References: <159646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159646#issuecomment-1037472741
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess if it survives enough of repeated testing on your side that's also fine, but now I am worried that we'd want a large number of attempts (or maybe take the old error message and try to prebuild the file?)
