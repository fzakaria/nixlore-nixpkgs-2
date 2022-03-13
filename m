From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-release: 0.20.2 -> 0.20.3
Date: Sun, 13 Mar 2022 07:43:12 +0000
Message-ID: <163240.c1066045488@nixpkgs.nixlore.dev>
In-Reply-To: <163240@nixpkgs.nixlore.dev>
References: <163240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163240#issuecomment-1066045488
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change LGTM, runs on x86_64-linux

- Don't fail dirty detection when a `HEAD` file exists
- Show more details on dry-run
