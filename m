From: "seqizz" <seqizz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kernel NULL pointer dereference with 5.11.21+
Date: Thu, 27 May 2021 06:50:10 +0000
Message-ID: <124403.c849378071@nixpkgs.nixlore.dev>
In-Reply-To: <124403@nixpkgs.nixlore.dev>
References: <124403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124403#issuecomment-849378071
X-GitHub-Login: seqizz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same:
```
~> lspci | grep -i network
00:14.3 Network controller: Intel Corporation Wi-Fi 6 AX201 (rev 20)
```
