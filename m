From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GraalVM native images unnecessarily reference the GraalVM store path
Date: Wed, 06 Oct 2021 11:23:58 +0000
Message-ID: <140544.c936036740@nixpkgs.nixlore.dev>
In-Reply-To: <140544@nixpkgs.nixlore.dev>
References: <140544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140544#issuecomment-936036740
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No more like patching the inner workings of `native-image` when/how it passes the library path.
