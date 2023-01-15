From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.google-nest-sdm: 2.1.2 -> 2.2.2
Date: Sun, 15 Jan 2023 09:21:43 +0000
Message-ID: <210858.c1383099748@nixpkgs.nixlore.dev>
In-Reply-To: <210858@nixpkgs.nixlore.dev>
References: <210858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210858#issuecomment-1383099748
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
error: builder for '/nix/store/xhfzakmww76n3vimhhjir6i4wf4j39ib-python3.11-protobuf-4.21.12.drv' failed with exit code 1;
       last 10 log lines:
       >   135 |   if (frame->f_globals != frame->f_locals) {
       >       |                                ^~
       > In file included from /nix/store/hi1kv51l7rba36vqr3gf6wcpg57aiy3y-python3-3.11.1/include/python3.11/Python.h:42,
       >                  from ./google/protobuf/pyext/descriptor.h:37,
       >                  from google/protobuf/pyext/descriptor.cc:33:
```
