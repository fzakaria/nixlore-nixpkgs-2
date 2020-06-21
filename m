From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some Mesa drivers break with patchelf 0.11
Date: Sun, 21 Jun 2020 15:00:37 +0000
Message-ID: <91145.c647139486@nixpkgs.nixlore.dev>
In-Reply-To: <91145@nixpkgs.nixlore.dev>
References: <91145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91145#issuecomment-647139486
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was only a problem for Iris for me. Reverting back to using i915 was fine (Coffee Lake).
