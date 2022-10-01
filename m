From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: enable `imap` extension by default
Date: Sat, 01 Oct 2022 16:23:42 +0000
Message-ID: <193925.c1264412800@nixpkgs.nixlore.dev>
In-Reply-To: <193925@nixpkgs.nixlore.dev>
References: <193925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193925#issuecomment-1264412800
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

uw-imap is available on brew: https://formulae.brew.sh/formula/imap-uw#default
Maybe we could get some inspiration from [the brew formulae](https://github.com/Homebrew/homebrew-core/blob/master/Formula/imap-uw.rb) to build it here? WDYT?
