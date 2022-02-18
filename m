From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuntox: init at 0.0.10
Date: Fri, 18 Feb 2022 21:29:12 +0000
Message-ID: <160548.c1045209492@nixpkgs.nixlore.dev>
In-Reply-To: <160548@nixpkgs.nixlore.dev>
References: <160548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160548#issuecomment-1045209492
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adisbladis @jwiegley although not directly depended on by emacs, adding this would simplify use of [crdt.el](https://elpa.gnu.org/packages/crdt.html), particularly for the darwin users who can't just download the prebuilt binaries.
