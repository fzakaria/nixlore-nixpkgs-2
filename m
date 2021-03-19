From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 100: thrift-0.10.0: 1 advisory [7.5]
Date: Fri, 19 Mar 2021 17:08:53 +0000
Message-ID: <116926.c802982859@nixpkgs.nixlore.dev>
In-Reply-To: <116926@nixpkgs.nixlore.dev>
References: <116926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116926#issuecomment-802982859
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CVE details indicate that `thrift` is vulnerable until version `0.13.0` (included), which is the version we have in `master`.
Version `0.14.1` seems to be the latest available: https://archive.apache.org/dist/thrift/ .
