From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsUnstable: disable kernel compatibility checks
Date: Wed, 17 Nov 2021 12:45:15 +0000
Message-ID: <145485.c971545271@nixpkgs.nixlore.dev>
In-Reply-To: <145485@nixpkgs.nixlore.dev>
References: <145485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145485#issuecomment-971545271
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, if users want to use zfs against a kernel that's (not yet) officially supported, they are free to do so via e.g. an overlay as you demonstrated it above.

That used to be my stance as well but recently every two weeks or so someone shows up whining that they cannot use the latest kernel with ZFS.
