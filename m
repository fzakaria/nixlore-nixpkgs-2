From: "InternetUnexplorer" <InternetUnexplorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kwin: apply @tildearrow's low latency patch
Date: Sat, 16 Jan 2021 04:21:49 +0000
Message-ID: <101041.c761369325@nixpkgs.nixlore.dev>
In-Reply-To: <101041@nixpkgs.nixlore.dev>
References: <101041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101041#issuecomment-761369325
X-GitHub-Login: InternetUnexplorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm wondering if this and #85541 should be closed, as it was mentioned in #108987 that an overlay is probably the best way to go.

For everyone here who was interested, I've set up an overlay and binary cache [here](https://github.com/InternetUnexplorer/kwin-lowlatency-overlay) which I plan on keeping up-to-date for the foreseeable future.
