From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] root: explicitly opt-out GPL-licensed libraries/plugins
Date: Fri, 07 Jan 2022 10:57:10 +0000
Message-ID: <153787.c1007317941@nixpkgs.nixlore.dev>
In-Reply-To: <153787@nixpkgs.nixlore.dev>
References: <153787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153787#issuecomment-1007317941
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If FFTW is disabled, it's probably because nobody had suggested to enable it yet, so we don't need to do anything about it. Regarding the GSL, it seems like it's needed for MathMore, is that correct?
