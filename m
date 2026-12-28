Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798481684;
	b=dmvX+pclTNXos8QmSHqC2T94qaG4uRgEJQRNDGiduN4DK32Yf67e2HgN38fg7kLhvcd8
	 Rmt41/k/MkcgWGRtnrtwzoyOjbf+XrhMTHHC9UeSHHWnzOeHLfIFc0A68nn/ZgOA9V6WM
	 z8AEkhgfLjLDW5FcxNcuEy/wwuMJOqazGIicITxkZ4xRPffG2uiVdf5oFm7NlIKpJ31Ln
	 vVbj1IfSXo13+fc04W5RB7tSmj7OwH4gXIMc+w4Ur/jV71qxatIoo7XTCWEoo8EZFq5tq
	 2mVGj106vwswr1sooL1I3gFRhNNjfnbkV+j5rlB8lm4IvC/ZT6G60lf61p/cStaWQaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798481684;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=v0nBarYuxuLFNdqLM7AQd40xsLvCbeY13bX1NBw4H3k=;
	b=4scy98PTbP1MK+YrUCs9KfeLZpBPQmwstfSnG2JiFi62xOK+h7x//7lnAP410RtaKp2v
	 XfK0MvuR9m87c8oc8zEs0vuEqbzCc9XbY2ZJMCbhh9WYTmdIuw5izvgW20Nrf9LbKJpvj
	 fWqbBPX4sf5Ro4og6NhJZFl2kkKUs2fCxI+urzzuSdg7bJ9z3VBGZ0BHFvTC81Nk+pqT/
	 R91h+tX11tTZrsRge4AH8l7FQsKaX5yGNz9frbnKucLbwGGuGs72RK3dC5GnOM9pGPi8H
	 wPwU8oH0Dot4996H4ZiROTHg6dYebFdMQhF2F8vW6s9H0KF5jSXjtZcWRRLhas2eomA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lu/SfRUy";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 240C1606A31F
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 18:14:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lu/SfRUy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E25091F000D9;
	Mon, 28 Dec 2026 18:14:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798481684;
	bh=v0nBarYuxuLFNdqLM7AQd40xsLvCbeY13bX1NBw4H3k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lu/SfRUynS66FwOGHUV8ijt9HYt99FCtn7VElIUJn66t8w8/czkLq2QNcpVDGOaPW
	 /HQHLwWaePnNNE20rR7CWYBfammweeXG26hWzu54P51WgcZJCbPoMpiImXuwv++Qpu
	 0jNiiSVKuRDUKolpeSK3fCYG6WAxt9zXN7vjHKSNJuGDCDYe/antw4Y/YmDFUV0duI
	 OSgYGEc4geZxMdNOvEY8W0yOaCQ0CuFFgT59/ayEijZqxrkNdj4bhfdJq5eqDk+S5t
	 UCo7mp0iBRARj6oiVpu+LDgW9zX/aXbxr3QfssTmsA2HDeu0dIG9KGlA1z6zdFMjAA
	 R2WVSHKDx2tfQ==
Message-ID: <sashiko-outbox-290708@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] usb: typec: mux: gpio-sbu: Enable optional vcc
 supply
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vishnu Saini" <vishnu.saini@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261228-gpio_sbu_vcc-v3-1-cbc0fb2e6199@oss.qualcomm.com>
References: <20261228-gpio_sbu_vcc-v3-1-cbc0fb2e6199@oss.qualcomm.com>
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
Date: Mon, 28 Dec 2026 18:14:43 +0000

> Some GPIO-controlled SBU muxes need their supply to be enabled before
> the AUX path can be switched reliably. One such platform is Qualcomm
> Eliza EVK, which uses an onsemi FSUSB43L10X mux.
>=20
> Enable an optional vcc regulator during probe so boards that describe a
> vcc-supply can power the mux before registering the Type-C switch and
> mux devices. Keep existing designs without a vcc-supply property working
> by treating the missing optional supply as success.
>=20
> Return probe errors other than the absent optional supply so deferred
> probe and regulator failures are still reported.
>=20
> Signed-off-by: Vishnu Saini <vishnu.saini@oss.qualcomm.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-gpio_sbu_v=
cc-v3-1-cbc0fb2e6199@oss.qualcomm.com?part=3D1
