From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: 5.60 -> 5.61
Date: Mon, 30 Aug 2021 20:09:57 +0000
Message-ID: <136218.r742027236@nixpkgs.nixlore.dev>
In-Reply-To: <136218@nixpkgs.nixlore.dev>
References: <136218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136218#pullrequestreview-742027236
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changelog looks good, the admin setting is stored to [localstatedir](https://github.com/bluez/bluez/commit/b97174f2ea60165060932f1c75897ee878d534fa). Though, I wonder how is the API authorized – did not notice anything briefly glancing at the code.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
