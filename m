From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: Various fixes
Date: Thu, 06 Oct 2022 17:14:57 +0000
Message-ID: <191861.c1270428878@nixpkgs.nixlore.dev>
In-Reply-To: <191861@nixpkgs.nixlore.dev>
References: <191861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191861#issuecomment-1270428878
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm confused as to why the port 80 issue wasn't caught earlier, but I won't make this wait on an answer for that. Thanks as always, @m1cr0man!

We didn't actually have an automated test for that configuration 😅 I added one in this PR though. Thanks for merging!
