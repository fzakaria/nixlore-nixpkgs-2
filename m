From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: avoid extra lines in pam files
Date: Wed, 17 Nov 2021 04:16:13 +0000
Message-ID: <145574.c971166398@nixpkgs.nixlore.dev>
In-Reply-To: <145574@nixpkgs.nixlore.dev>
References: <145574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145574#issuecomment-971166398
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> no output so there are no differences other than blank line changes

Excellent! I don't really want to delay this any longer, but is there some way this could be made into a test? PAM is super important to get right, so it would be great to have some actual proof that it generates what we expect.
