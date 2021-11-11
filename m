From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcre2: ftp.pcre.org looks defunct
Date: Thu, 11 Nov 2021 21:11:32 +0000
Message-ID: <145546.c966628246@nixpkgs.nixlore.dev>
In-Reply-To: <145546@nixpkgs.nixlore.dev>
References: <145546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145546#issuecomment-966628246
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hash is still ok?

It's possible. It's not generated code, but uploaded assets:

 - https://github.com/PhilipHazel/pcre2/releases/tag/pcre2-10.37

Though a simple TOFU check by breaking the hash can help verify.
