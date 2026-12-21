Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883142;
	b=xPOjc1b1+6bk2NSgK7g2kZp2jMHe8o/Z9KgJRqzfAf6S8YgpKI82g9OcsPdMSUDDidJB
	 avVqOfNa2F2XByRzzkna4gB065AcVnySZ7fZ6ixi84SWLacvRC9MW5Pe47MT43qS4Wcbu
	 wPB3sXs92nRYkjJSch2t037z/6wiJxhByQnF/du0otr/Q/HQ06ffWTsde5BbNO1uiJ6sN
	 QKDOcrkgnMZa/m0jgTtqTPRsbpvW//CSzZpus4eT4QoTxVGhApiUThZdqjjuZroqxbJRP
	 ucDPO97NZ/K6rp7xYgs3sT6jUY75LhmV9ldXjDLxvpEEJ5w6uX4w9fwmOrNA/P4rCrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883142;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gosoNYt36MlC8guKqPicncp3rdxVu6kuQ83XaxO1Imk=;
	b=BK7zvVtTV8YpmsV7aBKN7DecsHExi2JnyZ2CMlROJvUlRBR1iiWZX0GM3hR0qSy48Awz
	 CwNB1Ps6uiVSNN0TCXIEvAA5XwPTJL6ZVgHoEPIkKlLXNBPzgkp8xUkjMvoHN5xhT4izK
	 eMBaqnxPGuFTYjcUQHyYFsopfrT8o4Y/jrwKwI7E+254hdcN7u01FX0tUbTsbt/dZXkcP
	 dQvsUMZfL1ztZdIzGifMDjNqFuUFceTrYJKJrUUYpRynVwO2rrfD8co+iZLJBQ9egSVay
	 YEkL7qHSaMF3PBjL/JQrqHwZ1Rsc+5K/1h2ITqQ2aMqsgm3cd4ETbGcm/4cnS4Qwi8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ntnP63Ov;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3885E606A333
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 19:59:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ntnP63Ov
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 016721F000D9;
	Mon, 21 Dec 2026 19:59:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797883142;
	bh=gosoNYt36MlC8guKqPicncp3rdxVu6kuQ83XaxO1Imk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ntnP63OvrXSoJl0FOIr5eUg+zrjJhi03ijhKboRfcP3KGIgpqqDFqFAm/97T999ov
	 iClwWOYAOjBFSmLNwf+ODJoiBl2rQO+QfMpEOwa452Z3WNl9FFy7qqpi1adKTnWuyY
	 YYdYQjckrnGSCdWzh3892O+/W9DhyxUBnbKp8MDm19Sf7zdGFTjTPGKgKayJQZqTN6
	 WpbIundGhDwEqA9ECAVk9K1tbrQUTH4nzlitnLTPT7nTR7fDf53wtdqsIBZK2i0eX2
	 xqmIJ8m1Wj3zzsRBiFucnre2WD+ibwuDqG63P5LeL41WvElAWxbnbf0sKP5/6pqHpE
	 mnlgbd0mEPjoA==
Message-ID: <sashiko-outbox-283095@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.12] usb: typec: mux: gpio-sbu: enable when
 only used for orientation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261221171316.1184659-1140-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-1140-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 19:59:01 +0000

> From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
>=20
> [ Upstream commit 40a050c1bca6ddad5546feb88950b03b87dc8fc6 ]
>=20
> When used as orientation-switch only (no mode-switch, e.g. no altmode),
> the optional enable gpio remains disabled.
> Enable it from the switch_set() routine, in this case, when the
> orientation is set and the enable-gpios property has been provided.
> Move enable GPIO configuration after the swapped configuration has
> been done, to avoid possible glitches in case both signals are changed.
>=20
> Signed-off-by: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
> Acked-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>
> Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
> Link: https://patch.msgid.link/20260826-usb-fusb340-v1-v3-2-11927682504d@=
foss.st.com
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-1140-sashal@kernel.org?part=3D1
