From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python{27,310}Packages.deprecation: remove unittest2, break on Python 2
Date: Thu, 01 Dec 2022 17:25:16 +0000
Message-ID: <202236.c1334107783@nixpkgs.nixlore.dev>
In-Reply-To: <202236@nixpkgs.nixlore.dev>
References: <202236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202236#issuecomment-1334107783
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda Thanks for your review. I pushed an additional commit removing the override. I prefer to keep the two commits separate, as they each have their own purpose, but this should achieve what you want to see.
