From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coreutils, findutils, gnutls: fix build on 32-bit ARM
Date: Sat, 21 Nov 2020 10:25:39 +0000
Message-ID: <103925.r535956473@nixpkgs.nixlore.dev>
In-Reply-To: <103925@nixpkgs.nixlore.dev>
References: <103925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103925#pullrequestreview-535956473
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built ok on armv7l-linux. This is a backport of an upstream change that's preventing building almost anything on armv7l-linux. LGTM.

Reviewed-by: thefloweringash <thefloweringash@users.noreply.github.com>
