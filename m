From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: boot: luks: add option fido2NeedsPIN
Date: Thu, 26 Nov 2026 09:21:35 +0000
Message-ID: <213104.c7187848401@nixpkgs.nixlore.dev>
In-Reply-To: <213104@nixpkgs.nixlore.dev>
References: <213104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213104#issuecomment-7187848401
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- #573038 removed scripted stage 1, including this `fido2luks open` call. Could this be closed?
