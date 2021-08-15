From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.python-socketio_4: drop
Date: Sun, 15 Aug 2021 13:26:45 +0000
Message-ID: <127841.c899050398@nixpkgs.nixlore.dev>
In-Reply-To: <127841@nixpkgs.nixlore.dev>
References: <127841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127841#issuecomment-899050398
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok thanks.  As I say, it's not exactly non-standard, in the sense that unfortunately upstream intend you to use different major versions of the module via the same import (see the table here: https://github.com/miguelgrinberg/python-socketio#readme).

In case anyone else needs these versions, I now have them back in my NUR: https://github.com/graham33/nur-packages
