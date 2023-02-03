From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentsdb: 2.4.0 -> 2.4.1
Date: Fri, 03 Feb 2023 03:43:18 +0000
Message-ID: <213485.c1414821718@nixpkgs.nixlore.dev>
In-Reply-To: <213485@nixpkgs.nixlore.dev>
References: <213485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213485#issuecomment-1414821718
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> from what I can see fetchmavenartifact behaves exactly the same

It does behave exactly the same unless `classifier` is set. I checked that that is not the case anywhere in Nixpkgs.
