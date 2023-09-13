From: "tylerjl" <tylerjl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-vm-tools: 12.2.5 -> 12.3.0
Date: Wed, 13 Sep 2023 23:03:59 +0000
Message-ID: <253350.c1718422126@nixpkgs.nixlore.dev>
In-Reply-To: <253350@nixpkgs.nixlore.dev>
References: <253350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253350#issuecomment-1718422126
X-GitHub-Login: tylerjl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(arriving here because the CVE related to the replaced version is throwing results in my scanner)

@kjeremy based on the release notes it looks like this is primarily a fix release and I couldn't find anything breaking in the release notes. They deprecated something to do with `xml-security-c` but it doesn't appear anywhere in the package here so methinks it's all good :+1:
