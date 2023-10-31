From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Intel AX210 family (Framework Laptop wifi) regression between kernel 6.4.15 and 6.5.1
Date: Tue, 31 Oct 2023 13:50:02 +0000
Message-ID: <255288.c1787259752@nixpkgs.nixlore.dev>
In-Reply-To: <255288@nixpkgs.nixlore.dev>
References: <255288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255288#issuecomment-1787259752
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It can't find its firmware.  Do you have `hardware.enableRedistributableFirmware` enabled?
