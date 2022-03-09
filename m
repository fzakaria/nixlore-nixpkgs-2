From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-vm-tools: 11.3.5 -> 12.0.0
Date: Wed, 09 Mar 2022 21:33:54 +0000
Message-ID: <162891.c1063393911@nixpkgs.nixlore.dev>
In-Reply-To: <162891@nixpkgs.nixlore.dev>
References: <162891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162891#issuecomment-1063393911
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package should be changed to use the new `fuse3` support. See https://github.com/vmware/open-vm-tools/blob/stable-12.0.0/ReleaseNotes.md#-resolved-issues
