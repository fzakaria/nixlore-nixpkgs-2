From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] getmail6: init at 6.9
Date: Sat, 23 Jan 2021 19:24:42 +0000
Message-ID: <104054.c766165816@nixpkgs.nixlore.dev>
In-Reply-To: <104054@nixpkgs.nixlore.dev>
References: <104054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104054#issuecomment-766165816
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While here, I also updated to 6.14.

> If the Packages does not contain any tests add 'doCheck = false;'and apythonImportsCheck`.

Since this is not a library, I believe I don't need to any `pythonImportsCheck`. Could you confirm, if I am understanding it correctly ?

Thanks!
