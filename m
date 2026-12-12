Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797064851;
	b=yiOGKgd4JhXv2pc2GinDrOA14zI36Hga3nF8rkZBvaIGZleTj3amoMmmB1zlvIM6hDqk
	 D3aJuFhs2MtRjYuzCISjDDf6TchMoIc+ZbNUNAoNRjSfwh7Z82qUzyDMzedh08FtSxRx9
	 lq/DIiX6WFEbw0fH7BUG8A2PLebufkTfSuny5ISlNlBKx4q/eIpa7JjGZfEYu70fB8276
	 PomCpTPOOF9MeLwVmTewZ3NV1vEYyBXZEMXxT0Ai24s76LkN/UEOqBS9o8IhPTL70GbNA
	 Lu7RR2k5857FGHmqv6Z1k4lv7+jh/e3GyTKl7FkPJ2HpUDZO9NlgjEJgO+alWkbrSiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797064851;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=z8O0zmWFbhQpZbUHm0JfW/A8kTcjxJjtqlo15rS6Al8=;
	b=LSJBi9rSiXQ6MIU02YonS1F45CKfqmbhll6HUZ5SIZnYcNTmh/OkyrLeJsBhz/s/DVTD
	 jLFekDL0zDjizuJG2eGG10MNFY7cSG4NyvR3OwrsSPV3m5ggGb0ihzvz3elfrOkZCOxcp
	 B2FFvj6ndxmcjfBg0kNcQL/9TQeD2V5vi2WVobfh9RCB3VYQOyS4jTFD095a44jxx7ddY
	 MHISPw7Gc6lg4ZSF2Mh38va9Fn56HB3nde+YfA60QNv5L7Sj2p4Ul0NxhgZ2Bc3zzgiWO
	 aTzMk7O3zbyrlB3Ksy8JbHa2HYcvKhxIMpBLeF3kfhBkwPOm4XGi1YR46GNQHsyFnbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KOEUbR+L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 237E5606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 08:40:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KOEUbR+L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0E681F00936;
	Sat, 12 Dec 2026 08:40:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797064851;
	bh=z8O0zmWFbhQpZbUHm0JfW/A8kTcjxJjtqlo15rS6Al8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KOEUbR+LkM1nL2ApW1FjCxWIaXY119BzbSJDO8c7wHBWQPHln7yAq5VaqzeiXAua2
	 5UIW5HY0xi/TpacUUflBmvngFl+2zPvDiJ2jrW/qP8T9HjsZOmTFCN4Mo6Jh09bkXK
	 4UANcxBK6nmMCKI7WOgrnKb0M+vOIDYWyOINIBMCCtPwkfQ7V58Z6QJpBSZeHEQZPd
	 HmFmkYzwTxJfXDNNEfDqnZq5DQeLkcVHSMmHdbg/C3E+qb+qhldEaKLY/uiI1z2YCs
	 1ebd/pV/2C8Pa9I/p9K6VGueOaV/rq+4jFhx4m9NPPBLA8SiwAOo+W66f14eLGqbRP
	 2oJcu3ZKCxc8g==
Message-ID: <sashiko-outbox-265234@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] usb: core: check the eUSB2 isoc endpoint companion
 descriptor
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aristo Chen" <aristo.chen@canonical.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261212082304.238297-1-aristo.chen@canonical.com>
References: <20261212082304.238297-1-aristo.chen@canonical.com>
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
Date: Sat, 12 Dec 2026 08:40:50 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212082304.2382=
97-1-aristo.chen@canonical.com
