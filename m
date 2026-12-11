Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987115;
	b=dOmZNuKbDv4vNT3IFcUjV+b9wXOxdi0gKrATRUS8XtEdRUUe+0/OHyEktZ9T41QNkqnX
	 p6X76pMCMj5PJRA/Xygl3v+/FioTLsvdAtOg7y5azLv6VgVhrDaTuJYX6mJSkm/aGkULH
	 Cj09cZJUxLBbI+lPqYZgEMJxSOg3pQpDFoXhCQ4i0KDNGX+H7/Wwivi6b2yWduA6dZvoY
	 GQopPXHDNB6EeL3XycFM4jAEIM74kunaz6RqBcRgWUV/tRpADMwGsqXGSy5pPjRJz3rIa
	 kMAG4K+zQ4nlFcfE+FtBlSHroC1yUeLuYCR02mgL1smvIMsjPrLGY41JqlVigIdcKlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987115;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SXY0tDPYXz1JcY/eX9XPyfIRQp3Wt2qFxBD5FXcaN6Y=;
	b=h6plDkewITd99RxTktGx01Qq7R5Co2LTvJtEJWMp19TX+4Ewuf4Muw8IZcSZwT+u7kBB
	 DJ/o4qE+T9GyShZQGzplAuCyi9KcAxHkY0/wVSDovBJDjAEnlqDKzAFF5wk7TKljqFfrR
	 tyt7BmB6zsYE0zjog3J6QLvExF0TBW7QPer04k8i/Oq7qpuzBW+trG1TqL3SdKtTFrFY0
	 Ni5PAdk+lR/p1Rto+f/YJrnJPocKupZfuxHEjHug7/5Fyq9I7qA7OjBglWVZuOS2OeTI9
	 RFB1kzlgtT/oOBifYVqLsMBAMM8zcjaGs43ZBMw7DlO98G7WLACi9f0HdC3EQ2xL6Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DhGSF3fm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9567606A31A
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 11:05:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DhGSF3fm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 389C41F0092B;
	Fri, 11 Dec 2026 11:05:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796987115;
	bh=SXY0tDPYXz1JcY/eX9XPyfIRQp3Wt2qFxBD5FXcaN6Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DhGSF3fmptFwcb8Mc4KbNP8j53Bmu0pzCh+gMOT6d3JW5z295M9cQtAMIDsdQ5nlC
	 PolL/6wxl7W26DV5sdJa0VEClm/LNOi86h9irlSx2DG6EY2+OSi6TOCMD2jJI9LcOK
	 G0RehrpFT2BgqK4DRfpwHMBuby0KPDAyRMDTZ+3rOmXEjiHsgtr6SRtW55tmPA8OTQ
	 BhfosS7os2Q0GGkzEE3Katgie86aqZR4pXxoyQKloU7dhVmTvLZPWLWgo2s6GqT8Lu
	 aIREzy2T4ZGt4GBiKX48M9oxUmYrKU0blm9PObeZpBlkecLD3uEmHvn//7u1ssJIV3
	 EqC1mPDKPtKgQ==
Message-ID: <sashiko-outbox-263216@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: typec: ucsi: Fix deadlock between port
 unregistration and DP altmode work
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?Q2hpYS1MaW4gS2FvIChBY2VMYW4p?= <acelan@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261211104318.898570-1-acelan@gmail.com>
References: <20261211104318.898570-1-acelan@gmail.com>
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
Date: Fri, 11 Dec 2026 11:05:14 +0000

> From: "Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>
>=20
> Since commit 7aa7d4bf9d3f ("usb: typec: ucsi: Fix race condition and
> ordering in port unregistration"), ucsi_unregister_port() holds
> con->lock while it unregisters the partner and its alternate modes.
> Unregistering the DisplayPort partner altmode ends in dp_altmode_remove(),
> which does cancel_work_sync(&dp->work).
>=20
> If dp->work is running at that point, it is waiting in
> ucsi_displayport_enter() -> ucsi_con_mutex_lock(). That helper only gives
> up when the connector reports disconnected. With a monitor still
> attached the connector stays connected, so the work spins on
> mutex_trylock()/msleep(20) forever and cancel_work_sync() never returns:
>=20
>   INFO: task kworker/u98:3:351 blocked for more than 368 seconds.
> [ ... ]
>=20
> Fixes: 7aa7d4bf9d3f ("usb: typec: ucsi: Fix race condition and ordering i=
n port unregistration")
> Suggested-by: Andrei Kuchynski <akuchynski@chromium.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: Chia-Lin Kao (AceLan) <acelan.kao@canonical.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211104318.8985=
70-1-acelan@gmail.com?part=3D1
