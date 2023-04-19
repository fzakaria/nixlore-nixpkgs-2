From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radianWrapper: Explicitly set R_HOME and always have R in buildInputs
Date: Wed, 19 Apr 2023 07:17:43 +0000
Message-ID: <226447.c1514245735@nixpkgs.nixlore.dev>
In-Reply-To: <226447@nixpkgs.nixlore.dev>
References: <226447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226447#issuecomment-1514245735
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the use case for `wrapR = true`? Can we remove it entirely?
