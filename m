From: "Not-a-true-statement" <Not-a-true-statement@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Scream does not compile with Jack support when enabled
Date: Mon, 03 Apr 2023 12:59:34 +0000
Message-ID: <224467.c1494279104@nixpkgs.nixlore.dev>
In-Reply-To: <224467@nixpkgs.nixlore.dev>
References: <224467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224467#issuecomment-1494279104
X-GitHub-Login: Not-a-true-statement
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Error message?

There is no error, it just skips compiling it.
someone else ran it and i think they said that it skips compiling it with jack support because soxr is missing

`
-- Checking for module 'jack'
--   Found jack, version 1.9.19
-- Checking for module 'soxr'
--   No package 'soxr' found
`
