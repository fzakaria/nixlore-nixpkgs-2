From: "drmrcol" <drmrcol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `emacsPackages.map` fails due to hash mismatch
Date: Thu, 24 Feb 2022 10:59:29 +0000
Message-ID: <161544.c1049738467@nixpkgs.nixlore.dev>
In-Reply-To: <161544@nixpkgs.nixlore.dev>
References: <161544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161544#issuecomment-1049738467
X-GitHub-Login: drmrcol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres a few days ago you have commited a change (https://github.com/NixOS/nixpkgs/commit/1dc68f203cc0d495dcd271d973590511adb1aaa6) that fixes hashes of some emacs packages from elpa.gnu.org to master.  Could you also add the changes to 21.11 so that your fix is included in the stable branch. Thanks!
