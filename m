From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Pantheon 6.0.2
Date: Thu, 05 Aug 2021 02:22:29 +0000
Message-ID: <130380.c893112463@nixpkgs.nixlore.dev>
In-Reply-To: <130380@nixpkgs.nixlore.dev>
References: <130380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380#issuecomment-893112463
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak Have you tried the latest elementary OS 6.0-rc2 image? Just found that the issue I mentioned in https://github.com/NixOS/nixpkgs/pull/132003#issuecomment-889552094 can also be found in the 6.0-rc2 live environment, can you reproduce that (on the elementary OS image)? Probably needs to be reported to the upstream if yes.

(This should have been fixed in this PR, see 6e0c343a567128a17deb020cd13448a7a5a7999e)

![来自 2021-08-05 10-19-12 的截图](https://user-images.githubusercontent.com/20080233/128280787-59f06dfd-09c9-490d-aea8-102f18a60960.png)
