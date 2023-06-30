From: "alxsimon" <alxsimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] new python population genetics modules
Date: Fri, 30 Jun 2023 04:50:36 +0000
Message-ID: <240183.c1614122551@nixpkgs.nixlore.dev>
In-Reply-To: <240183@nixpkgs.nixlore.dev>
References: <240183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240183#issuecomment-1614122551
X-GitHub-Login: alxsimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I stumble on something more complex than I can handle.
packages msprime and tskit happen to have C bindings, which seem to need special care https://github.com/NixOS/nixpkgs/issues/40835#issuecomment-1265306633
If you know a clear guide on how to do that this would be much appreciated.
