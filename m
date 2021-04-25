From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ftgl: 2.1.3-rc5 -> 2.4.0; cimg: 2.9.6 -> 2.9.7; dialog: 1.3-2210306 -> 1.3-2210324; docutils: 0.16 -> 0.17.1; fme: refactor
Date: Sun, 25 Apr 2021 23:01:47 +0000
Message-ID: <120625.c826403814@nixpkgs.nixlore.dev>
In-Reply-To: <120625@nixpkgs.nixlore.dev>
References: <120625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120625#issuecomment-826403814
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverted the docutils bump in https://github.com/NixOS/nixpkgs/commit/fbf8ee0a701b3e28ae25c5263e8af2938621ca61 as it causes a mass rebuild.
