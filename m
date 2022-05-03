From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gstreamermm: 1.10.0 -> unstable-2022-05-03
Date: Tue, 03 May 2022 10:18:48 +0000
Message-ID: <171274.c1115942986@nixpkgs.nixlore.dev>
In-Reply-To: <171274@nixpkgs.nixlore.dev>
References: <171274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171274#issuecomment-1115942986
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks : )

errors were

```
No C++ return translation from GstMiniObject* is defined.
No C++ return translation from GstBufferList* is defined.
No C++ return translation from GstValueArray is defined.
No C++ return translation from GDateTime* is defined.
../gstreamermm/audioconvert.h:17:10: fatal error: gstreamermm/valuearray.h: No such file or directory
```
