From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_nss=5Flatest:_3.76.1_->_3.78.0;_firefox{,-bin}:?= =?utf-8?q?_99.0.1_->_100.0_=F0=9F=A5=B3_;_firefox-esr:_91.8.0esr_->_91.9.?= =?utf-8?q?0esr?=
Date: Tue, 03 May 2022 10:11:21 +0000
Message-ID: <171332.c1115937775@nixpkgs.nixlore.dev>
In-Reply-To: <171332@nixpkgs.nixlore.dev>
References: <171332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171332#issuecomment-1115937775
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You reordered the patches, but that seems easy to fix.  (Doing that avoids this PR rebuilding `nss`.)
