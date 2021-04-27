From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeWrapper doesn't cross-compile to windows
Date: Tue, 27 Apr 2021 18:42:09 +0000
Message-ID: <120726.c827832546@nixpkgs.nixlore.dev>
In-Reply-To: <120726@nixpkgs.nixlore.dev>
References: <120726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120726#issuecomment-827832546
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

replace makewrapper with something creating a binary, such as https://github.com/NixOS/nixpkgs/pull/95569 (https://github.com/FRidh/make-binary-wrapper)
