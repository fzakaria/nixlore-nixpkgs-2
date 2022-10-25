From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme: add missing setrlimit call for lego
Date: Tue, 25 Oct 2022 10:26:44 +0000
Message-ID: <197702.c1290326546@nixpkgs.nixlore.dev>
In-Reply-To: <197702@nixpkgs.nixlore.dev>
References: <197702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197702#issuecomment-1290326546
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right. I think https://github.com/NixOS/nixpkgs/pull/197544/commits/f2831a98b7fc3401c85033b834228725dbcb1511
should also fixes it. I did not had this commit on the machine, where I saw the error.
