From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clangStdenv does not strip on Linux
Date: Thu, 16 Sep 2021 14:34:04 +0000
Message-ID: <138013.c920958261@nixpkgs.nixlore.dev>
In-Reply-To: <138013@nixpkgs.nixlore.dev>
References: <138013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138013#issuecomment-920958261
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, you mean wrap GNU binutils' strip to add this flag? That sounds fine to me.
