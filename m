From: "Tchekda" <Tchekda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfrankenstein: init at 0.9.1
Date: Mon, 20 Jun 2022 14:23:56 +0000
Message-ID: <177031.c1160511975@nixpkgs.nixlore.dev>
In-Reply-To: <177031@nixpkgs.nixlore.dev>
References: <177031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177031#issuecomment-1160511975
X-GitHub-Login: Tchekda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> _Builds_ on macos 10.15, doesn't leave an executable result. 

FIxed, since it was a go package I supposed it would work on macos also but looks like it doesn't.
