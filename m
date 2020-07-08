From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.buildLayeredImage: fix created=now
Date: Wed, 08 Jul 2020 12:57:32 +0000
Message-ID: <92692.c655502216@nixpkgs.nixlore.dev>
In-Reply-To: <92692@nixpkgs.nixlore.dev>
References: <92692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92692#issuecomment-655502216
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you! The change looks good to me, but could you add a new test for this case to prevent future regressions?
