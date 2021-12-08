From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unifiedpush-common-proxies: 1.0.0 -> 1.1.0
Date: Wed, 08 Dec 2021 10:35:21 +0000
Message-ID: <147078.c988692914@nixpkgs.nixlore.dev>
In-Reply-To: <147078@nixpkgs.nixlore.dev>
References: <147078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147078#issuecomment-988692914
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only thing I am interested in is if this change breaks anything.

You gave me the following info:

|   | sandbox enabled | sandbox disabled |
| --------  | ------------------- | --------------------- |
| before change | ???      | builds | 
| after change      | doesn't build | builds | 

So I can still not tell if there is any setup that works with the old version, but doesn't work with the new version.
