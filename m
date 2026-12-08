Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722382;
	b=LaJc8sA/xRWsW+AE02oXVe9Xz9l/n3/0zy+ReoOEQRvMTzoY6Eig+cIJOUKwIsBWVG7f
	 FifaJy5x5s9/8vti3bNsbbgjlYR2ckY8nK/5TnyJcjnc4bE8tIzM0bJvruJjyzallqSUW
	 auRvbjDtDMurCbitsUBVJMLJH6gpjegrgmKVlPoBiAP5Xv3QPXfCSFvgfpIQnA3UCqnk0
	 WeE2k9ZSYl3XhXBsppZa9V8/h9EqCkag4N4pH9tWMuF5UuR0d5rifPLdYhSeaCtM9oHFG
	 ee58brS+4muNTX/FSmSr2FdWXxcqQPLvNntR5VvN2Z3ppH8RHXM7q6IZ1Qes9x8pGXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722382;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3HAZXqQshkbFxHAH6Ai4/BQfUgK/5Rkx55wVBwbVe8E=;
	b=Z45osyOikakVctFvWnDl5OJkrZ39g0urhbf46WY8toI+Ib0CT17LPhT/W5Jqi7ZivIox
	 E3QOAAqEZvdb2Vx0bB+1I0LMuXxiMvA2GwzV4kgZUY3nC6NMTWippR2gIj7+yRM03WtDq
	 RktsLiUXqwjgcfQtONn4F3PTg/8IHRO6rbQbq3whgmCuSmHiq5D0z+DMz+LHiIFS0vXod
	 GPuWEwrBDRwuFfnshtgCgZtHTbkbjYJJhA6hZgrXjtFNTxJpzyCPeBdui154jjtijATva
	 B3Adt7QYr4EnoBxpXSdC36Im+LiIqtuC31CTjOgdOeWAumSL7olA1Ki/Rjxz/PZxawQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NQTT99zn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD3C9606A682
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 09:33:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NQTT99zn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AFE91F00A10;
	Tue,  8 Dec 2026 09:33:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796722382;
	bh=3HAZXqQshkbFxHAH6Ai4/BQfUgK/5Rkx55wVBwbVe8E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NQTT99znTMw5rwUgO9yJ/NsR7ehaAyX6T5AD0K7C732M5hN135OuXHNSzyAaEFZBx
	 BpX6zFl0hgUrfuNsAazo466QPj+n1KTmtfoUfA1cSdkkyGuumr0ZryO3Q7dxSOzJfM
	 Da7fb4rn8itSw1RFJ4Fym6klmUSbAUXSVx8DJLpvXaISLqH1FLFgxn44nxqwH28PZ6
	 ygSV0eS9/nIptPoxTRJxSvkz7QffPHBdZ0tqncVWlYQlpYeUTu6EIsBm2gnd2I2iSE
	 PR5nmW6ttHHtp4C72O19BaoiGfswHYv2CHREiFxnLzaUwtXy63qyN27OpiqBkkQDnu
	 /RFnrJ1zszA2Q==
Message-ID: <sashiko-outbox-256090@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: misc: onboard_usb_dev: Add missing GL3510 device
 ID
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fei Shao" <fshao@chromium.org>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261208-fix-next-gl3510-v1-1-bbe18158b6ce@chromium.org>
References: <20261208-fix-next-gl3510-v1-1-bbe18158b6ce@chromium.org>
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
Date: Tue, 08 Dec 2026 09:33:02 +0000

> Commit b447e9efe50a ("usb: misc: onboard_usb_hub: add Genesys Logic
> gl3510 hub support") added the "usb5e3,626" compatible entry in
> onboard_usb_hub.h, but omitted the id_table counterpart in
> onboard_usb_hub.c.
>=20
> Add the missing GL3510 entry in onboard_dev_id_table, so the driver can
> bind to the hub when enumerated.
>=20
> Fixes: b447e9efe50a ("usb: misc: onboard_usb_hub: add Genesys Logic gl351=
0 hub support")
> Signed-off-by: Fei Shao <fshao@chromium.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-fix-next-g=
l3510-v1-1-bbe18158b6ce@chromium.org?part=3D1
