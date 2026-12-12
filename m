Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797049010;
	b=BNVOiAuARCtsKzha7qUueKeKW9ayTq1L/DReiOKPG7bjrSSscYSH8b/nYPp85UcESXm3
	 Xx/Bdayeq1b//LgJJDzjI6+LPWu6PSiEoCb3QYnNzQSn0J8bS7rbmF26ZlZzgrEFibZyP
	 N3vD1BtEE3hED4BTjg1NwN5drzj2hO8dVw0JBMhUOKPlpoZWJ9ntdX5QmHRFlXwRuvYEv
	 xfeC+9ZNLL4xt4KCPrzILIkzX/KebNJS6oBelIUag13yV4J8Xvm2roU9RC6hncvHxMg1w
	 d3mpo+puNkIvBg1BoNc24hxtGo/TrggSEGLRg6xtSVi+U8OQmBs4wKpDOh4AyCOAs8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797049010;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=X32bqTPCylG1Uaghl+oJBd8G3CNpm66C6rg8XuSN6ck=;
	b=YxDBqkvpafsW1l9qN/Hx5W1v8v3W6r1GZP8El2c/wlqJRoP+3IAw1mnp+7mrJZP7PrjD
	 sqF5BgCbpHfWzE9fF3bpi5M4hruTM9WZEw06RlLNLiDrgw/IiLlWmrCXJCvGIEWHYZRA1
	 2meNe4zpY5SikJH2mRtct182uInT8HXuj9b3d4vrj9+BJQjOMICLv9znq3TcUbc+24UvZ
	 7RQq2aV1coNRsuCgK550knOBKVaNOgGUZPRmyvfqlIMceO1/h8sPjR86Yq4O+FtMcphGU
	 S4W/GikaEjV1XqeB7i/XVgQ5IG3xODUpvyomuTWvEmWKq7zM6HJhxunxFcAoWRacN+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MYntfrMr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51AE8606A329
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 04:16:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MYntfrMr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFB7B1F01564;
	Sat, 12 Dec 2026 04:16:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797049010;
	bh=X32bqTPCylG1Uaghl+oJBd8G3CNpm66C6rg8XuSN6ck=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MYntfrMrx1F/CPMT+y5kCGZy1K1o/YAVuPTPrZBXotELK6dokQnz9RByIW9XYrHEK
	 rrNss3/l94SwXf1yphIF7TGUNRWw8L62APjFPMeLlvTjeMjfYym1ET/L+2Dpg7MDz4
	 SXibNgSugsbOGhieuW6p+dsda6QgXtVrG0qaifwq6P4GfHTe3HV5OwhAN/EHQIUkae
	 pBkUBLROXHdJ5VRN2Q0/wQvOrapPcyZD5gmrc2e+jJEbcXXSHzycuJrUP6yB84Qwk1
	 WHaSacgryNjmXY10BXLFlz9SfX/wOmCteydB5BDaRG1Y5UFMxhlR3f9CgvbTDimAfd
	 luqMdJu6Hdzcg==
Message-ID: <sashiko-outbox-264999@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] usb: gadget: m66592-udc: guard against empty
 ep->queue in IRQ handlers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ziheng Wei" <zihengw03@163.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261212040251.44470-1-zihengw03@163.com>
References: <20261212040251.44470-1-zihengw03@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 04:16:49 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("usb: gadget: r8a66597-udc: guard against empty ep->q..."): 2
  potential issues (1 Medium, 1 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212040251.4447=
0-1-zihengw03@163.com
