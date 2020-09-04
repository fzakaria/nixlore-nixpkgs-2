From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] systemd: build libudev.so "separately"
Date: Fri, 04 Sep 2020 12:59:30 +0000
Message-ID: <97051.c687128661@nixpkgs.nixlore.dev>
In-Reply-To: <97051@nixpkgs.nixlore.dev>
References: <97051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97051#issuecomment-687128661
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Roughly 100x smaller.  EDIT: and as written now even libudev isn't twice in there, I think.
