From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf: init 3.22, 3.23 and 3.24
Date: Fri, 02 Jun 2023 08:58:52 +0000
Message-ID: <235392.c1573395166@nixpkgs.nixlore.dev>
In-Reply-To: <235392@nixpkgs.nixlore.dev>
References: <235392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235392#issuecomment-1573395166
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have needed to package the latest versions of `abseil-cpp` to get `protobuf` to build.

I have a few questions:
- Should we make `abseil-cpp_202301` (the latest) the default ?
- Should we make `protobuf3_23` (the latest) the default ?
- Should we remove older versions for those two packages ?
