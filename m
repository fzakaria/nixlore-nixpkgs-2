From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update vcsh to 2.x
Date: Mon, 06 Sep 2021 09:33:14 +0000
Message-ID: <136720.c913499820@nixpkgs.nixlore.dev>
In-Reply-To: <136720@nixpkgs.nixlore.dev>
References: <136720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136720#issuecomment-913499820
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am very sorry I didn't notice the `sile` update, that should be put in a separate commit, so exactly two commits:

- vcsh: 1.20170915 → 2.0.1
- sile: 0.10.14 → 0.10.15

Otherwise the vcsh package builds and runs, LGTM.
