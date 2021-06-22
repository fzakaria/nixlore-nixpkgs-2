From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] makeWrapper: Add a test and support for deduplicated vars
Date: Tue, 22 Jun 2021 21:17:15 +0000
Message-ID: <127678.c866340066@nixpkgs.nixlore.dev>
In-Reply-To: <127678@nixpkgs.nixlore.dev>
References: <127678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127678#issuecomment-866340066
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay since I wanted to make sure every attempt works for sure (and since I wanted to procrastinate from actually implementing the functionality), I implemented a test.

@talyz @xworld21 @symphorien Can you take a look at the second commit if it adds all test cases you think it needs?
The test does currently not pass since I have not adjusted the implementation yet.
