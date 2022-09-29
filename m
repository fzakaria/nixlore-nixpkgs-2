From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] foomatic-db ppd files
Date: Thu, 29 Sep 2022 17:53:43 +0000
Message-ID: <133537.c1262618144@nixpkgs.nixlore.dev>
In-Reply-To: <133537@nixpkgs.nixlore.dev>
References: <133537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133537#issuecomment-1262618144
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated and rebased the branch.  The branch is now using the newest version of `foomatic-db`, released yesterday.  The release added a couple of RICOH printers and an epson printer.
                                                                                                                                    
All packages still build fine, and the automated test for the new `patch-ppd-files` setup hook still passes.                        
                                                                                                                                    
It would really be nice to have this pull request finally be merged into master.
