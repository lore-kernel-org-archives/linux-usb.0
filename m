Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798066823;
	b=fEzHAHSF9YBfNmHKN6SttQ/dEmI1+p+PaESFoK6TV0ygUa+CaCnlDDCFj/960sVUz6qL
	 qdDBsE+pI7Jsf0xxUKwhL8oyyIIUCFplkGf8f/WMcut8AL/Dy9fuaLuvZcnn/SzgMOUcN
	 Objm1H17NVHzt5NoxEFLisbcnZsLDSxWV8WFBLuBNWHxQlBR5GBe3PcOtU6bRSPOJQBn9
	 9Tse2F53VhqeYBf8j7OrN88Zn1/aCi6DywicRapK+JHo6+5wlV+Uja1s1mL2QCGoMr6DE
	 dUmtfTqr08l5eQH++wzd2cn2XuS/9f5PDbG1oZtfWRHHzxT/gBTvaFatUMQJRwQ4eBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798066823;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=W9QWjCOpmfg48pKkU/5uiEuNCcUk53tmS8gv7S4fxS0=;
	b=r3+7v7tOMdyj6+GDSPkhcAlesARJKtCwritk69fzZ3bv0wJ0jZSOafd/6s4sv3gZ7Far
	 St4O33AfofJKw/cga1tPgKIICfenzO7EwtQyiPGncFDyMFyL9A7GU15nmZfMGSFIMIqvZ
	 /4JkJgOE66nh+iwSgy7vevQHgdHIl1vH45fimteyJ03MHb95zMznDt5VpRWOfEu438FQI
	 4wuxD2n4gtVUxUG6Ghl05ksevA+U/P2rpbI3TaldvpNU1i9xGtZnIpXdzCT82nSbooQ94
	 UqPPeZMS29nYOYUcfMgL5/vwV7XVRNWJbDvLwSL6XXhNM4iFakpkLNAFB1lVThsBXqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=APpjbo23;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8278606A31F
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 23:00:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=APpjbo23
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EA971F000D9;
	Wed, 23 Dec 2026 23:00:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798066822;
	bh=W9QWjCOpmfg48pKkU/5uiEuNCcUk53tmS8gv7S4fxS0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=APpjbo23ppUVXDJ4m80eP15lvn1jK46aX23mB0VRptetLJjeQ2XIGmE59uef1EjKo
	 zxPlWoPqtYwJgBj+PkDK5D1DKXv5GC1u9uK1Kc9WVR57mLM7Nc5jgQs/t34uMf7gtd
	 9LqH58LS8/2ZbJNZVe7rjw8iltfNXT1qktHYs4Nmy82WskA3b48BtD/8Eq05rlkz6S
	 d6eICaIgDYA2l1z8oCjvcAbU0g8/Y1vaRGOabOi33DoLqoQ7sx1Zp76VBeyF0INTZf
	 gLYPQ1ZZ+2y41BHfdYnFFim32Dgw06huBuMDkPoDOZ8QQd3x/2l9ygbR8+PGawedm9
	 S5dYUgzl4hvlw==
Message-ID: <sashiko-outbox-286630@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: typec: fusb302: Don't stop toggling at a lone Ra
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiaxing Hu" <gahing@gahingwoo.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261223225359.57126-1-gahing@gahingwoo.com>
References: <20261223225359.57126-1-gahing@gahingwoo.com>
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
Date: Wed, 23 Dec 2026 23:00:20 +0000

> A powered cable with nothing at its far end shows Ra on one CC pin and
> nothing on the other. While toggling as a source the FUSB302 stops at Ra
> as well as at Rd. fusb302_handle_togdone_src() finds no Rd and restarts
> toggling, the chip stops at the same Ra, and so on for as long as the
> cable is plugged in.
>=20
> Set TOG_RD_ONLY while toggling as a source or dual role, so that Ra alone
> does not stop it. Rockchip's vendor driver does the same. With Rd on the
> other pin the driver still measures both pins and still sees Ra.
>=20
> This needs the default Rp current while toggling, which the driver uses
> since commit 59e4dc9e1f8c ("usb: typec: fusb302: Toggle with the default
> Rp current"). With a higher current the chip still stops at Ra.
>=20
> On a TaishanPi 4M with an empty powered cable, FUSB302 interrupts go from
> 68 per second to 0, and those of its I2C controller from 3800 to 0.
>=20
> Fixes: c034a43e72dd ("staging: typec: Fairchild FUSB302 Type-c chip drive=
r")
> Cc: stable@vger.kernel.org # 59e4dc9e1f8c: usb: typec: fusb302: Toggle wi=
th the default Rp current
> Assisted-by: LLM
> Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223225359.5712=
6-1-gahing@gahingwoo.com?part=3D1
