From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql-workbench: 8.0.21 -> 8.0.30
Date: Thu, 27 Oct 2022 22:28:23 +0000
Message-ID: <191174.c1294189060@nixpkgs.nixlore.dev>
In-Reply-To: <191174@nixpkgs.nixlore.dev>
References: <191174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191174#issuecomment-1294189060
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![Captura de tela de 2022-10-27 19-11-45](https://user-images.githubusercontent.com/15693688/198407979-edad5ab6-11f2-4767-9be5-92b71a89129c.png)

![Captura de tela de 2022-10-27 19-23-30](https://user-images.githubusercontent.com/15693688/198409805-0b0efc4e-840c-4362-b92a-e46763db9646.png)

![Captura de tela de 2022-10-27 19-25-56](https://user-images.githubusercontent.com/15693688/198409822-cab65216-da9d-4777-91fb-92d82c87ec12.png)

Tested it with the following docker command: `docker run -e MYSQL_ROOT_PASSWORD=my-secret-pw -p 3306:3306 -d mysql`

Working nice on GNOME running latest unstable and on i3wm running latest stable.
