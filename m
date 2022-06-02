From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: eliminate build references when cross-compiling
Date: Thu, 02 Jun 2022 05:28:32 +0000
Message-ID: <173952.c1144451725@nixpkgs.nixlore.dev>
In-Reply-To: <173952@nixpkgs.nixlore.dev>
References: <173952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173952#issuecomment-1144451725
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The shell change seems ok, but not sure about the buildPackages change. Can't that be changed in the derivation file itself?
