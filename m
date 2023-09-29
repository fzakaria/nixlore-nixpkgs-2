From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: sent a warning and alias it to transmission_3
Date: Fri, 29 Sep 2023 20:01:38 +0000
Message-ID: <258058.c1741416536@nixpkgs.nixlore.dev>
In-Reply-To: <258058@nixpkgs.nixlore.dev>
References: <258058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258058#issuecomment-1741416536
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like `transmission: rename **from** transmission_4`. And Transmission 4 contains at least one regression causing data loss, see the original PR: https://github.com/NixOS/nixpkgs/pull/215316#issuecomment-1485097961
