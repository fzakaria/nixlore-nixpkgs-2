From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: Fix compilation on aarch64-darwin
Date: Thu, 16 Sep 2021 17:03:28 +0000
Message-ID: <137512.c921075995@nixpkgs.nixlore.dev>
In-Reply-To: <137512@nixpkgs.nixlore.dev>
References: <137512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137512#issuecomment-921075995
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about the Clang version? I expected a newer Clang version since Nixpkgs uses a newer Apple SDK on Apple Silicon.
What I don't understand is why it now fails again when it compiled previously for you.
