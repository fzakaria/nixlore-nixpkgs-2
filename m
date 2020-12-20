From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autoPatchelfHook: fix bug introduced by #101142
Date: Sun, 20 Dec 2020 08:29:22 +0000
Message-ID: <106830.c748578589@nixpkgs.nixlore.dev>
In-Reply-To: <106830@nixpkgs.nixlore.dev>
References: <106830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106830#issuecomment-748578589
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a comment explaining why we return on a failing ldd/sed command.
