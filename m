Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796327803;
	b=hVBHzOQ7uVWnZ7fLIvgxFYDqDP2B9Q1fmnmNvW0IgxW78CoLRzt6r6fV5cXEUGXFvaSt
	 xJLvLgkn58UGAv4MXhGb7Onqd2Or8XVQCOUuBAfgpFr0iOiN0SrKnrCjd30iGm9yIaz5u
	 q6UETfspq6XjYh97PptD3+L4d7xGQCVjTHzFL2EtEs48iE3PB1SByxytRLS07deV0Gyjo
	 MYsQbcAtTfVSsL5vWgjBvZo772IE6vDCw7Prcyan2Vmg+EAq1UD2Qq50ZmUKpupo3XAU2
	 KXIVLFMB+HtvPG43/83sSFaDduSPjH5nNbonGVV2nIjgIdfyhW8UYgmGUCsM+68ln8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327803;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=KwwLpnPJb060ZaVrV71Boy4crYtW5D4LJ6CaDyKMttI=;
	b=gu/qvyIW5zqF6RBpojHFItO7uUeVfJ5hnRAaJ9NUgb9H54w7U4mcA0ymeRB83wLFONaI
	 LGx9X4GrI7iXJUuvQq8dVaeibRhgw3ss3tBqHClPSqnARDNFxpRXy6X/DvaxX1jY3zm0y
	 sWWsxAxqTDJc3Ld9/XjiL+1FNBwo14+dp8OVouAxyxouZ/HLoHHnSHtHqoO3IdE3A22Ha
	 tvrOq8fu/CkmC53uQrg+EHJ7hVptz0KrZ1Z2pp2ULlReyjiO571Ydn8g+H69Buc4C7qBu
	 6xmBRla50gw/6A6vTUB1wBnPIrv+5oe72kjnBIq+iiLSIHC4vqwVSUXdgdc0zdlYP2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CQMiEH7O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC023606A32C
	for <linux-usb@vger.kernel.org>; Thu,  3 Dec 2026 19:56:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CQMiEH7O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 710321F00931;
	Thu,  3 Dec 2026 19:56:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796327803;
	bh=KwwLpnPJb060ZaVrV71Boy4crYtW5D4LJ6CaDyKMttI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=CQMiEH7Oz1UP8b+17rj/PAsAzgJM3BLHLEW/aNrbKTMFKpo8iC4tYrIp1wL7oFKVD
	 5FEX7bm18C12cjmbirENJxRC/X3wV73Rt0ISGcgOmb1ATRcyl5a4ITU4bUZeDyXpiD
	 3rbz8TGzT2oc0KAOyHe6BMWbSCz4gfGDbfheC2Md1MAx9tbZrN5418tADfzv5xAGWg
	 q7LDK8KQM8oNvnIOxM9VLGRU2hsUXTOCeucaSGLZMIn0FbJnNF2Xn4El4vVAsLTcbb
	 lVJLHZo5MNLl0uI5hXN9vgXB6riQj+MQxyyvapk5nqTAtAFsCl6u+qMYcn2D2A+FHV
	 J+W74mKUocLqg==
Message-ID: <sashiko-outbox-248576@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] USB: serial: cp210x: add ID for Kamstrup 1900 MHz
 frontend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bruno Thomsen" <bruno.thomsen@gmail.com>, linux-usb@vger.kernel.org
In-Reply-To: <20261203195406.11600-1-bruno.thomsen@gmail.com>
References: <20261203195406.11600-1-bruno.thomsen@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 19:56:43 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

> The Kamstrup 1900 MHz RF frontend module for Wirepas 5G Mesh (DECT NR+)
> networks uses a CP2102N to bridge the UART of its nRF9151 to USB.
>=20
> Previous RF frontend modules (444 MHz and 870 MHz) used the built-in
> USB of the EFM32 Giant Gecko and are not handled by this driver.
>=20
> Signed-off-by: Bruno Thomsen <bruno.thomsen@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203195406.1160=
0-1-bruno.thomsen@gmail.com?part=3D1
