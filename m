From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gfal2: init at 2.22.2; gfal2-python: init at 1.12.2; gfal2-util: init at 1.8.1
Date: Thu, 17 Nov 2022 00:19:35 +0000
Message-ID: <200100.c1317862347@nixpkgs.nixlore.dev>
In-Reply-To: <200100@nixpkgs.nixlore.dev>
References: <200100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200100#issuecomment-1317862347
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build gfal2.passthru.tests.gfal2Xrootd
@ofborg build gfal2.passthru.tests.gfal2Mock
@ofborg build gfal2.passthru.tests.gfal2Dcap
@ofborg build gfal2.passthru.tests.gfal2File
