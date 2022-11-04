From: "iopq" <iopq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] v2raya: init at unstable-2022-02-06
Date: Fri, 04 Nov 2022 17:46:15 +0000
Message-ID: <158554.c1303943243@nixpkgs.nixlore.dev>
In-Reply-To: <158554@nixpkgs.nixlore.dev>
References: <158554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158554#issuecomment-1303943243
X-GitHub-Login: iopq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/197876 the xray package is merged

in my service I have a `package` argument that defaults to xray but can be changed to use a different package

I suggest the service have the same option, so that v2ray is not installed by default
