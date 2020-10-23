From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bundler warns about non-writable files when in bundlerEnv
Date: Fri, 23 Oct 2020 17:57:39 +0000
Message-ID: <101479.c715490569@nixpkgs.nixlore.dev>
In-Reply-To: <101479@nixpkgs.nixlore.dev>
References: <101479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101479#issuecomment-715490569
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made an upstream pr https://github.com/rubygems/rubygems/pull/4032 that would allow us to set an environment variable to avoid these messages.
