From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: official zeronet is abandoned, please patch or replace with active forks
Date: Sat, 21 May 2022 14:41:40 +0000
Message-ID: <173276.c1133645511@nixpkgs.nixlore.dev>
In-Reply-To: <173276@nixpkgs.nixlore.dev>
References: <173276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173276#issuecomment-1133645511
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it has security issues, I'd suggest `meta.knownVulnerabilities = [ "some explanation" ];`  (or CVE numbers if they exist)
