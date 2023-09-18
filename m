From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outputcheck: init at 0.4.2
Date: Mon, 18 Sep 2023 07:57:34 +0000
Message-ID: <255738.r1630467735@nixpkgs.nixlore.dev>
In-Reply-To: <255738@nixpkgs.nixlore.dev>
References: <255738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255738#pullrequestreview-1630467735
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream has quite a lot of tests so you probably want to run them in the checkPhase https://github.com/stp/OutputCheck/tree/master/tests
