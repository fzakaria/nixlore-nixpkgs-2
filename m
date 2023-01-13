From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] default-crate-overrides.nix: add gtk-sys (gtk3)
Date: Fri, 13 Jan 2023 17:11:24 +0000
Message-ID: <190610.c1382150820@nixpkgs.nixlore.dev>
In-Reply-To: <190610@nixpkgs.nixlore.dev>
References: <190610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190610#issuecomment-1382150820
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like now gobject-sys is failing before it even gets to the crates here.

(Also, would you mind sticking to at most one commit per crate? The commits are a bit noisy to read through when they go back and redo earlier commits. Thanks!)
