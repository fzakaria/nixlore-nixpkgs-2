From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luajit_2_0: 2.0.5-2020-08-09 -> 2.0.5-2020-09-27, luajit_2_1: 2.1.0-2020-08-27 -> 2.1.0-2020-09-30
Date: Thu, 01 Oct 2020 08:41:04 +0000
Message-ID: <99227.r500128755@nixpkgs.nixlore.dev>
In-Reply-To: <99227@nixpkgs.nixlore.dev>
References: <99227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99227#pullrequestreview-500128755
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tried some test suites; no errors found and some problems confirmed solved on aarch64.  (There are some lua packages that still haven't added any workaround for that incompatibility.)

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
