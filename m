From: "pnelson" <pnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextdns: 1.7.0 -> 1.7.1
Date: Sun, 23 Aug 2020 14:37:15 +0000
Message-ID: <96072.r473016939@nixpkgs.nixlore.dev>
In-Reply-To: <96072@nixpkgs.nixlore.dev>
References: <96072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96072#pullrequestreview-473016939
X-GitHub-Login: pnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Running this locally fine. The changes in this release affect the shell script used to install on systems that use a more traditional file system hierarchy and thus shouldn't affect the NixOS package or service.

Reviewed-by: pnelson <pnelson@users.noreply.github.com>
