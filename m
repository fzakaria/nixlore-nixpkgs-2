From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcmi: init at 1.0.0
Date: Thu, 15 Sep 2022 19:10:19 +0000
Message-ID: <189729.c1248501357@nixpkgs.nixlore.dev>
In-Reply-To: <189729@nixpkgs.nixlore.dev>
References: <189729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189729#issuecomment-1248501357
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, removed it. I've also disabled building tests since we don't run checkPhase (because sandboxed tests for this package are kinda broken).
