From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "linux-firmware: 20230625 -> unstable-2023-07-24"
Date: Wed, 09 Aug 2023 17:07:43 +0000
Message-ID: <247184.c1671825857@nixpkgs.nixlore.dev>
In-Reply-To: <247184@nixpkgs.nixlore.dev>
References: <247184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247184#issuecomment-1671825857
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

actually 20230804 doesn't work, maybe I missed something during testing (but it booted earlier today and nixpkgs commit hash didn't change, so maybe it's a heisenbug on new firmware)... I'll try bisecting linux-firmware
