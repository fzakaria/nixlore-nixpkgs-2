From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexus: 3.32.0-03 -> 3.37.3-02
Date: Sat, 08 Jan 2022 14:52:38 +0000
Message-ID: <153171.c1008013190@nixpkgs.nixlore.dev>
In-Reply-To: <153171@nixpkgs.nixlore.dev>
References: <153171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153171#issuecomment-1008013190
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* 3.33.x fixing [CVE-2021-37152](https://support.sonatype.com/hc/en-us/articles/4404115639827)
* 3.34.x fixing [CVE-2021-40143](https://support.sonatype.com/hc/en-us/articles/4405941762579-CVE-2021-40143-Nexus-Repository-3-HTTP-Header-Injection-2021-09-01)
* 3.36.x fixing [CVE-2021-43293](https://support.sonatype.com/hc/en-us/articles/4409326330003) and [CVE-2021-42568](https://support.sonatype.com/hc/en-us/articles/4408801690515)
* 3.37.1 : updates logback v1.2.3 to v1.2.9 [because of a low/moderate vulnerability](https://help.sonatype.com/repomanager3/product-information/release-notes/2021-release-notes/nexus-repository-3.37.0---3.37.3-release-notes#NexusRepository3.37.03.37.3ReleaseNotes-UpdatelogbackLibraryVersionlogback)
