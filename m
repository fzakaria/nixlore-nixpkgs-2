From: "bertof" <bertof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bibtex-tidy: init at 1.8.5
Date: Wed, 01 Feb 2023 06:42:36 +0000
Message-ID: <213590.c1411542491@nixpkgs.nixlore.dev>
In-Reply-To: <213590@nixpkgs.nixlore.dev>
References: <213590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213590#issuecomment-1411542491
X-GitHub-Login: bertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed you are right. I first tried with a complete derivation and later found out how all the `nodePackages` derivations are organized. I forgot to remove the old file. Let me fix that.
