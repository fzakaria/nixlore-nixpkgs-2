From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When updating `nixpkgs-check-by-name`, it should be run on Nixpkgs
Date: Sun, 24 Sep 2023 18:29:56 +0000
Message-ID: <256789.c1732638971@nixpkgs.nixlore.dev>
In-Reply-To: <256789@nixpkgs.nixlore.dev>
References: <256789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256789#issuecomment-1732638971
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is however fairly slow and expensive due to the Nixpkgs copy.

OfBorg performs checkouts all the time. I don't think this is significant.

To run it locally, this style of test runner is not great, but we can refer readers to the instructions for a manual run.
