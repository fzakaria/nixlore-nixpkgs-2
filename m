From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetty: 9.4.41.v20210516 -> 9.4.43.v20210629
Date: Mon, 23 Aug 2021 15:17:07 +0000
Message-ID: <132287.c903866841@nixpkgs.nixlore.dev>
In-Reply-To: <132287@nixpkgs.nixlore.dev>
References: <132287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132287#issuecomment-903866841
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. I'm assuming the bin directory contains a script to execute `java` with the jetty jar as an argument. I'll take at look at it.

I'm curious, what command were you using to attempt running jetty? 

I've seen jetty included in frameworks such as Spring, so I'm curious about how it's used standlone.
