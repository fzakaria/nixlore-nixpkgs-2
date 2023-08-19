From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.05] jhead: add patch for CVE-2022-28550
Date: Sat, 19 Aug 2023 22:15:26 +0000
Message-ID: <250164.c1685121588@nixpkgs.nixlore.dev>
In-Reply-To: <250164@nixpkgs.nixlore.dev>
References: <250164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250164#issuecomment-1685121588
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the contribution! Maybe the easiest solution would be to simply move the 3.08 version from master to 23.05. As far as I can tell they have the same public interface so it should not cause issues.
