From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rex: init at 1.13.4
Date: Thu, 09 Jun 2022 15:35:08 +0000
Message-ID: <173454.c1151288083@nixpkgs.nixlore.dev>
In-Reply-To: <173454@nixpkgs.nixlore.dev>
References: <173454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173454#issuecomment-1151288083
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the aarch64-darwin failure is unrelated ( `error: attribute 'nodejs-10_x' missing` ).  Do I need to disable rex it on that arch?
