From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-esr: use latest Rust
Date: Fri, 30 Apr 2021 17:16:37 +0000
Message-ID: <121290.c830240148@nixpkgs.nixlore.dev>
In-Reply-To: <121290@nixpkgs.nixlore.dev>
References: <121290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121290#issuecomment-830240148
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll re-test the same with thunderbird and file a PR.

Should have said so, I'm already on it. There are some changes needed as the latest thunderbird release does not include the changes from Firefox ESR (yet) that allow it to build.
