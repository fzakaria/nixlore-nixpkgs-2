From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake-language-server: init at 0.1.1
Date: Thu, 28 May 2020 22:01:18 +0000
Message-ID: <89062.c635631451@nixpkgs.nixlore.dev>
In-Reply-To: <89062@nixpkgs.nixlore.dev>
References: <89062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89062#issuecomment-635631451
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for the python packages, they should have the installable path, so the commit subject lines should be:
```
python3Packages.pygls: init at ...
...
```

otherwise LGTM
