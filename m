From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/usbguard: rework
Date: Thu, 23 Jul 2020 13:59:17 +0000
Message-ID: <93702.c663023470@nixpkgs.nixlore.dev>
In-Reply-To: <93702@nixpkgs.nixlore.dev>
References: <93702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93702#issuecomment-663023470
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am in favour of using StateDirectory and logging to journal. In that case the some of the options for custom directory paths should be dropped. I will create a patch.
