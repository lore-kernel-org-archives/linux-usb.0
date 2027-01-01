Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798791681;
	b=0ONZrV241iFowJv9/nrMWIK5GyPrfRTudRuABGkkh5TXBF6Hmv7fBeATs4K5y2vGCiDd
	 31cE099QaZk0yO9EpTa//xhxDNnBgfeqfAWEGgPFQG9AQWmqRGGSyY6qBGkqDf2NZlfBw
	 PqAZ+YpurZD7+2nqjokBRVLyFcDHnAB1dz55QxQIxhuf8aaqzMHsicfFzQVX4/1FJuR2f
	 xgzGNdx9+W4MloBdVBpmSWi6d+fycojj3CmuRY5o4b4qTpiEiB3FzE8EJu2HjEkMqqbZj
	 5VHQoARplquc+S6ZDewN0m7HPquZ+6fhaqXz0Hf9VNooonkS1uZzKJsIMeTuaJA6RnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798791681;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HBw5M8GpVFw5/Aw4m6yverYEM7y4tLV4An92gi7t7qQ=;
	b=F0QT5TSLVqW6EUD5ijQC5/6Ldv5edw5pR3NWbhIHspuBaJUl8dtrzp9io+8oa1+N0yBU
	 jOWy1MkmVmzDqrEU5fowKmm4V7w5ik4NkVTQgDK64zcygvWzbHTySHhNtcGJoSX038wuu
	 K9wAEdcYnZGBSbT/SYl4pYqm/DK0V8H0DlLt6zC91DHo6nm5mWDAqhVM2OfH5zzRptMIH
	 5CeydPpCvQbkAkZmGqTYTvwRrE/MQHqwzmdGypDWYOnEee6JnIn3oX10lpOfbUBWw7uny
	 HX7LwCHXO9b8IP913O4vsH5h5vJgp52rAgokJiHBCtnaxyYY/RCJRIuwQadEmNZHovA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K31C8G8s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89389606A31F
	for <linux-usb@vger.kernel.org>; Fri,  1 Jan 2027 08:21:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K31C8G8s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 091701F000C4;
	Fri,  1 Jan 2027 08:21:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798791681;
	bh=HBw5M8GpVFw5/Aw4m6yverYEM7y4tLV4An92gi7t7qQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=K31C8G8s0UrZ1e3Ic3DkNfe12HYlVwA2t/qpo1h2Ezkk0ZhN4yGYSpadQV8kpWiSj
	 zFBDiJ3FGgon0ryw5cEdhPT6T9oSEo99VgSDvCOrK50iWrq9sz6CKw343L1re5qDFu
	 pVhUYL38k8Xvu+URo40pLxKcsVCYfu4bXQgjgGc2hzmrJdOJ0WCtN3/qObVICm8fUG
	 A1oIPM34+Xg7FxGi4R/Xh0TvQtO+0p4U1BHzxohNf/4o2lBin+EPJ24MMFXpevPPQb
	 AutTTRINbC2YbSQWMhC1GqDHPk1rw+9svZPZ4d7QCkaKas2W2Zq1DoeTnpctL/WmU7
	 VT/rVv5h0YDAw==
Message-ID: <sashiko-outbox-294568@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: misc: usbio: fix kernel-doc for struct
 usbio_device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rajanwita Bandyopadhyay" <theunseriouspupu@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20270101074821.1518-1-theunseriouspupu@gmail.com>
References: <20270101074821.1518-1-theunseriouspupu@gmail.com>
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
Date: Fri, 01 Jan 2027 08:21:20 +0000

> The kernel-doc comment for struct usbio_device duplicates the
> @nr_gpio_banks and @gpios member names instead of documenting
> @nr_i2c_buses and @i2cs. This causes W=3D1 build warnings:
>=20
>   usbio.c:117 struct member 'nr_i2c_buses' not described in 'usbio_device'
>   usbio.c:117 struct member 'i2cs' not described in 'usbio_device'
>=20
> Fix the member names to @nr_i2c_buses and @i2cs, and correct the
> descriptions from "busses"/"bank" to "buses"/"bus".
>=20
> Fixes: 121a0f839dbb ("usb: misc: Add Intel USBIO bridge driver")
> Signed-off-by: Rajanwita Bandyopadhyay <theunseriouspupu@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101074821.1518=
-1-theunseriouspupu@gmail.com?part=3D1
