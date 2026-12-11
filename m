Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005117;
	b=4qfepsUwQbccbPXVLVgiovejMMaPJWgOMzzfVD+ZDeDrIJlIkqc6OaceqyEutyL04dAJ
	 O8hbjVsE7c+ygAdDwSlyIpR/xP8IRGSU3aE2N+zEGyzZHzzK/9TUA3m6fN0KtoHreXUFK
	 wu6DiPDTFpqT5iuwqUi4W2EtnYxieREdvFfl8BvYlVq7aMHYJjgnPHbcaJmVqPJUbnArX
	 tglvbWCK33Eypu8g3yO4kqct+2cDHLYpKhBMNM9h4KPHm/V5HjsPVvpEv1bqoA9mZq7xa
	 NkwrB4AbCk5cu1VSNgZ6SfrQyRAiccochvejm7Nc1LEyOfb/yEqEQoYo0KgCOHaLhEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005117;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=U3qLz0Znb40AWDw/X/OiPnBAVYZN/DfZ7I+9SFO+LFA=;
	b=fElQnCfvU3H+PwahoHPRJLPcBbyI8PYUjwx3sdqzgw6JXjQgBXM7HYT+3xh3HeT3CLiS
	 D1ZRE9N2VtswmoFO3toig1OUG/qAn3a520u4JkPaMVWa+abU4MbM8sqXRjspopZ+qiw4a
	 V8S28z99XKI0Otxp3eY4p12fkz+yKvIoNQ3kaEFGOWaDOdxdF6HZ7/ZP2h4pkP7QzLShQ
	 wh1BeRXRZ7cmp4qxBOT6TzSAFPUbDmckqHBdkVqb41Aac5M9puns6nxOAFncXxCbdnGu+
	 TL3wIgX+V5SKcMsMAv4Dy4Et0MCtRHVSAdwaRZDnZhjLmwPGT8bHHHR7M6cuBbP1e0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VihKVB1j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FC8A606A31A
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 16:05:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VihKVB1j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1AA121F01566;
	Fri, 11 Dec 2026 16:05:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797005117;
	bh=U3qLz0Znb40AWDw/X/OiPnBAVYZN/DfZ7I+9SFO+LFA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VihKVB1jU+uoZHy1ez13m45dkr/B5ecHMgXoodwNBVIhdqjICB9dDwkIcOJLUiNr7
	 /WhJa0QzZ25CJKLo/qMVytU33pUzdZeLS5X4/BbSAI2rwQU2VfKWNpTNnW9cqYsAs5
	 nVBput3lTIxrh7I1MzTM0FUYYyrDMIAXU6cNsOCsxUWdRBspuR9JvIEKa5+C2cacvR
	 4Nu6ln9QK2OKC9wzgYhWTi/qaMd7YBwM7p304pMs6fjPf6uGlZxcTrFabLPaL9LL4x
	 yiVs2iJfVhvMEgO9buTEFudAS4AgESLCvYuwST6fcQuJtVSwpzKOG/CcjvBDvfIrnP
	 p/vDxdkqUnCqA==
Message-ID: <sashiko-outbox-263903@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: xhci: Guard DbC trace events with
 CONFIG_USB_XHCI_DBGCAP
Reply-To: sashiko-reviews@lists.linux.dev
To: "Torra Sowmya" <sowmyatorra@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261211155946.35795-1-sowmyatorra@gmail.com>
References: <20261211155946.35795-1-sowmyatorra@gmail.com>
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
Date: Fri, 11 Dec 2026 16:05:16 +0000

> Commit dfba2174dc42 ("usb: xhci: Add DbC support in xHCI driver")
> added seven DbC trace events without configuration guards, although
> their callers are built only when CONFIG_USB_XHCI_DBGCAP is enabled.
> With DbC disabled, these events generate unused code and data.
>=20
> Move the DbC request event class and its four events alongside the
> other three DbC events so all seven share a single
> CONFIG_USB_XHCI_DBGCAP guard.
>=20
> With the tested x86-64 configuration and DbC disabled, size reports
> a reduction of 4663 bytes in xhci-trace.o: 2047 bytes in text and
> 2616 bytes in data.
>=20
> Fixes: dfba2174dc42 ("usb: xhci: Add DbC support in xHCI driver")
> Signed-off-by: Torra Sowmya <sowmyatorra@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211155946.3579=
5-1-sowmyatorra@gmail.com?part=3D1
