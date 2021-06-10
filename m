From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.notify-py: hardcode paths to aplay and notify-send
Date: Thu, 10 Jun 2021 17:00:15 +0000
Message-ID: <126478.c858788673@nixpkgs.nixlore.dev>
In-Reply-To: <126478@nixpkgs.nixlore.dev>
References: <126478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126478#issuecomment-858788673
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's test whether macOS still works:
@ofborg build python3.pkgs.notify-py
