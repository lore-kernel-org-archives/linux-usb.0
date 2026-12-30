Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798653272;
	b=DUKdEj2WMaWsKPf1ghYOsge6PzEMi8deKeWjo+m2/PsnrBBMuLplt57r0LzSQC1LwB/U
	 M4rwVb91Hq1GEP+jOw/siQ+AokAKo7nAhWeAz2A8PplP9cir7JZM5L3yGDNf9rDWYic4B
	 zehFbXmF4KiD00JVozWHvGrmjsOs1DlhpSmIiLjSNeI1PoDwWhtFt7jPJIGzYOQzqPaGh
	 4dC8YOlTjsXP1Oq/eDWzywPfIUjDzTqZ/0tIwNYI32Cos5lAnpSNcftYyYs0hAnHiYnKl
	 tB4yaIn+tDvyAT7nKkVZUvWauwyd0E4V7tvN6txU9bsB4p07fCejN2eQZ+rdeLk6FNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798653272;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RZ/qK5sCDOC4ajNxD2uoygD0ywY7rCqoutae+dal+Rw=;
	b=fKTMSQoQIe9DPIAqaMrBUKAQ4tXQNfjpjYM8PsEImSxfiNLyrw8vbU3ft2Ms+l2cP+87
	 FrJVDjeY7E7Oy1gwAgw9rZWVUS0nAovE64yLMcChxuekcHUuKrCFVYFCWBxRGQIt4xmLs
	 Y+Zmq0KOKWK2MbGJhd9Yqd1SmLU9S62W27UbzuGp4Hwzp2h1jE2+biWsRsquZPGdGeyxy
	 pJVZqXziuucTJpRx2fUNUj2L64y4ijWn9MIbHcc71dXUourvueRv2quWcKwKpNoAzQzHz
	 4uliQCFi9D1DyxaQCFOQInExVjNtc8ziv1ls7cszKHvg7WhE2GL51ZhZuVwTwbIp3gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PDflhavL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84D04606A683
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 17:54:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PDflhavL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F02FB1F000CE;
	Wed, 30 Dec 2026 17:54:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798653272;
	bh=RZ/qK5sCDOC4ajNxD2uoygD0ywY7rCqoutae+dal+Rw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PDflhavLHKQbSxL6ueVNvQrPuWWPBrlLw+vDzqQ0JeVCEekGyEqlFMZzmQ9Hscn2A
	 CefSqlV63TCXdba3EbgAmLnTZADq3cTyriG17Km33Fo93/HokUAI6hSAzZxNwCBqgV
	 0Mo5BzdPPjCZ57i6WmIpjFrfxUQyVjPcgmc3mkw/2dzthSQHk9RDOSUyxDQFaDxk0B
	 DPvpNwYDlYgC5qgWpgc7zJQKqIoyWj3WYLN7cQ62e+vsnZ2K1wzHH0fQdahQ8dLqZ2
	 lH7PWApWzGfcGgto9EX0iqvCalO1BB4IdJf5RF7FWK2ZDl1iaLEt//Z+1WTITM9Pk+
	 5fRSwe+bdH52A==
Message-ID: <sashiko-outbox-293152@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] USB: cdc-acm: add NO_NOTIFICATION_EP quirk for NoronDX
 touch panel
Reply-To: sashiko-reviews@lists.linux.dev
To: "Filip Schauer" <filip@mg6.at>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261230174645.864540-1-filip@mg6.at>
References: <20261230174645.864540-1-filip@mg6.at>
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
Date: Wed, 30 Dec 2026 17:54:31 +0000

> The touch panel interface of the NoronDX arcade controller (USB ID
> 2e3c:5767) is a CDC ACM function whose control interface has no
> notification endpoint. Its ACM functional descriptor nevertheless
> advertises SET_LINE_CODING and SET_CONTROL_LINE_STATE support
> (bmCapabilities 0x02), and the device works with usbser.sys on Windows,
> which sets DTR and RTS through the default control endpoint.
>=20
> acm_probe rejects the device with -EINVAL because of the missing
> endpoint, so on Linux only the usbserial_generic driver can be bound to
> it, which cannot set DTR and RTS.
>=20
> Add a NO_NOTIFICATION_EP quirk that lets acm_probe accept a control
> interface without endpoints. Without a notification endpoint, the
> notification URB and its buffer are neither allocated nor submitted.
> Line coding and control line state requests use the default control
> endpoint as before.
>=20
> Signed-off-by: Filip Schauer <filip@mg6.at>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230174645.8645=
40-1-filip@mg6.at?part=3D1
