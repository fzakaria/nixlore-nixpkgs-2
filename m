From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_bootstrap: disable failing timezone tests
Date: Tue, 27 Oct 2020 14:02:48 +0000
Message-ID: <101843.r517738177@nixpkgs.nixlore.dev>
In-Reply-To: <101843@nixpkgs.nixlore.dev>
References: <101843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101843#pullrequestreview-517738177
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Good for `staging-next`, I believe.  It seems to succeed on `master`, perhaps the tzdata update was exactly in `master..staging-next`.  Diff/approach looks OK to me at a quick glance, too.

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
