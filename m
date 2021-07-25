From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: helvum: build broken on unstable
Date: Sun, 25 Jul 2021 17:48:34 +0000
Message-ID: <131498.c886235910@nixpkgs.nixlore.dev>
In-Reply-To: <131498@nixpkgs.nixlore.dev>
References: <131498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131498#issuecomment-886235910
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue links to this pull request: https://gitlab.freedesktop.org/pipewire/pipewire-rs/-/merge_requests/103

Not sure how it's with crates, but the dependency could be patched using this patch: https://gitlab.freedesktop.org/pipewire/pipewire-rs/-/merge_requests/103.patch

(This is the alternative to waiting until that's resolved)
