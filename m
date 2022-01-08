From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/test-driver: add polling_condition
Date: Sat, 08 Jan 2022 12:13:49 +0000
Message-ID: <146905.c1007972037@nixpkgs.nixlore.dev>
In-Reply-To: <146905@nixpkgs.nixlore.dev>
References: <146905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146905#issuecomment-1007972037
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thank you very much for your patience. the code looks good.

as it makes the test driver more complicated with another public interface, i would feel much better having a test that tries to test the polling condition behavior for correctness. can you write one for that, too? we can merge this pull request before and then have another pr for the test to relieve you from the burden of potential rebasing.
