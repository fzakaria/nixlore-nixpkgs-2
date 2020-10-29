From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] libguestfs: unmark broken
Date: Thu, 29 Oct 2020 19:55:43 +0000
Message-ID: <102077.c718985412@nixpkgs.nixlore.dev>
In-Reply-To: <102077@nixpkgs.nixlore.dev>
References: <102077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102077#issuecomment-718985412
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin isn't going to run since the builder is dead, aarch isn't supported because `xen` isn't, and the rest is green. I think this is good to go.
