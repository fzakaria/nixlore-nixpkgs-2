From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrootd: fix plugin location using RPATH
Date: Thu, 17 Nov 2022 15:43:17 +0000
Message-ID: <200830.c1318828027@nixpkgs.nixlore.dev>
In-Reply-To: <200830@nixpkgs.nixlore.dev>
References: <200830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200830#issuecomment-1318828027
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl https://gist.github.com/ShamrockLee/1d8975be628b943ff04fd8a0439f2dfc#file-xrdcp_pr_200830_543c75d-err

```
LD_DEBUG=all xrdcp root://eospublic.cern.ch//eos/opendata/alice/2010/LHC10h/000138275/ESD/0000/AliESDs.root /dev/shm/ 2> /dev/shm/xrdcp_pr_200830_.err
```
