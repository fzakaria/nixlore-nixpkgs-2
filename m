From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.cherrypy: disable failing tests on Python 3.11
Date: Thu, 23 Feb 2023 23:01:04 +0000
Message-ID: <217849.c1442543110@nixpkgs.nixlore.dev>
In-Reply-To: <217849@nixpkgs.nixlore.dev>
References: <217849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217849#issuecomment-1442543110
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why do you think disabling the tests is the correct course of action? We should first make upstream aware of the issue and figure out whether the project even works correctly under Python 3.11.
