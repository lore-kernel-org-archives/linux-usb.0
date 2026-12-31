Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798690304;
	b=hmv9x1I35Rw1Birj11cQdPbiPuSthMua1qHe/RAKYQYBst4PRiG7yEHKkocWdXHnJIMh
	 CO2u5/BQYCNsl4p1T0Jj4ZuIohvMRy2IbOGdI+shmGoQBBVTfwd28o3cJ3aMnMPFiQDXG
	 B+NAArBGSN4YnwgDs+5o5iqb/a/5nq5NIksU5kSWKhh/ZhFONoxXCaklyKC523u9Ko2RF
	 PB51gcrRDmXUBJoMqQvjGK9TwMOroWvbm/Kmu6Lz+lPKQwZUGx/qRTMNDeOvAPOB2nXf9
	 iTJcK0cK+DvzfNIgu74+lwPsdv7sxc39EtxifwnXTamh+nPZe2nafQCVsEPsxdWHi8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798690304;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Eqqd96ufvtI7rOlFSirvojILPF2eqnBlGLVK2QltYxY=;
	b=fq5Mv8wpaOfe40gZvBiOIxr88dN6dkHJsvEtmRVHOqXpBxZJdtaN4XnsGxzDhMKvT63f
	 vS0V1UsbukjKe6tLs6XUmYlo+ZpNYEpQuXItubQ7NLaZhMj5GQRDRbYJlvPH09LFjj2lG
	 WbZu8gaYqDd1k4MpzEqGkQjrXAupwW93jF0WLgXCnsQ6/xxR3cJBoxzhCCzeUE09MmIDQ
	 nPZeSV0b0ov9fhvnnbxFJRvCVzjttn71XK5owZZyHU4oJZmWWuWmWFOfhLSLbJ2xFD5Pk
	 FdvEiCMW/x+J9pEKf1SKshp9yZvw2z9dWGAPkq7bCIvfOvNYRVGIwIe0MPSHk0X7Pmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DM2N2xaR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28BE4606A31F
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 04:11:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DM2N2xaR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 968B21F000DA;
	Thu, 31 Dec 2026 04:11:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798690303;
	bh=Eqqd96ufvtI7rOlFSirvojILPF2eqnBlGLVK2QltYxY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DM2N2xaRiRkwKF70U6WoU7OxfQCjbou8CcbNMf026h9U4WFZBo2YTPQdFvAXYF3eq
	 paT4FAbGsdr9SrXSQ/UJYmDn5YQY4XPFE9W/R6lhvXBx3TWphIdmeXI6rKI0bL9L1j
	 hV/0nA/D3aH48ztEyJ86N86b9ucXMY35ugFUW1Pt2GMIJgDO7VpJnUKTfbC/A3NzDV
	 7YZex/pUt7/3mv8Qu2sEnVLAWYaylXWsxZ4l4ExQcxp7WtjJDAusAinW11xqVm+kfk
	 mbgkxwNZT+Jc9H7OvsrHMKUpQS+Ej4OAxnpm+ul12dLH8hCV5MKNlv22/Py2EtMG8w
	 mfrLbVPvyyoxg==
Message-ID: <sashiko-outbox-293563@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] USB: quirks: Add WINDOWS_CONFIG_REQ_SIZE for Razer
 BlackShark V3 for Xbox
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nathanael Atkins" <natkins73@berkeley.edu>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <bR1ln9bPQsCopUyV5fnVpg@berkeley.edu>
References: <bR1ln9bPQsCopUyV5fnVpg@berkeley.edu>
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
Date: Thu, 31 Dec 2026 04:11:43 +0000

> From: Nathanael Atkins <natkins73@berkeley.edu>
>=20
> The Razer BlackShark V3 for Xbox only enable battery info, eq, telemetry,
> and charging state if they see a Windows like single full-length request.
>=20
> The non Xbox version of this headset already has the
> USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE quirk set. The Xbox variant behaves the
> same, both with the dongle and with a wired connection, but uses different
> PIDs which are added in this patch:
>   0x0a51 (wired USB-C)
>   0x0a58 (2.4 GHz dongle)
>=20
> I've verified that adding these two quirks enables the control and
> telemetry features both with the dongle and with a wired connection.
> Without them the headset does not respond properly.
>=20
> ChatGPT was used to help me diagnose and fix the issue.
>=20
> Tested-by: Nathanael Atkins <natkins73@berkeley.edu>
> Signed-off-by: Nathanael Atkins <natkins73@berkeley.edu>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/bR1ln9bPQsCopUyV5fn=
Vpg@berkeley.edu?part=3D1
