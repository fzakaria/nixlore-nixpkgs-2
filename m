From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luajit: 2.0.5-2021-10-02, 2.1.0-2021-10-27 -> 2.0.5-2022-03-13, 2.1.0-2022-04-05
Date: Wed, 20 Apr 2022 07:38:35 +0000
Message-ID: <168450.c1103570339@nixpkgs.nixlore.dev>
In-Reply-To: <168450@nixpkgs.nixlore.dev>
References: <168450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168450#issuecomment-1103570339
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some more testing and found no issue.  I've [noticed](https://qa.debian.org/excuses.php?package=luajit) some luajit issues in debian after recent update, but that was just for ppc64el which we don't _really_ support.
