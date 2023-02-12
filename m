From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnutls: add some key reverse dependencies to passthru.tests
Date: Sun, 12 Feb 2023 11:34:29 +0000
Message-ID: <215868.c1427008869@nixpkgs.nixlore.dev>
In-Reply-To: <215868@nixpkgs.nixlore.dev>
References: <215868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215868#issuecomment-1427008869
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, this way if `know-resolver` is broken on some platform we still get `ngtcp2-gnutls`
