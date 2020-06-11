From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] p7zip: switch to maintained fork
Date: Thu, 11 Jun 2020 16:26:20 +0000
Message-ID: <90140.c642789163@nixpkgs.nixlore.dev>
In-Reply-To: <90140@nixpkgs.nixlore.dev>
References: <90140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90140#issuecomment-642789163
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c 
> Maybe remove cross-commit references? Now they do not match (as Git seems to choose to include changelog into commit hash)

Just to be clear, you mean keep the ``This reverts commit 5e52a39.`` but lose the
```
p7zip is now switched to a maintained fork, see commit:
944f51c71328ce0e6bca32ad5da17738fa8a64c6
```

Correct?
