Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798202390;
	b=Y1vY1iqObu946gUK+RYwx7U2c6R+XGuoLmbQ/S2cG1ef/vToBYnSXm3t2BbutEgx2y2F
	 DsjlKwy8SaZNUmEzzp12vGmI9b6D5UXPDJUyhcZBAJhM7nMGjYKehYjhkjqoVzCDUQiUT
	 Vm3qH9FVstlfhUTLEHZTVQmwY6hX+Ym8rqle+T+ngyX6RNUQspuk9dzFFDhcATTfRBYGt
	 NTeFk41fWAaPyclhll8svJKeEoV+vUp8Jy7PmxpjaXgvSjXWYGsOwVpRSCDRCUS9V84p5
	 R9l3f/WnWOa+XIin60dQxWmvsfM8AdmObFpO8cvmGWK7rNt8nY8zzwZ6aeaz8c2iFBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798202390;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1YhzYlf5aeos5yDUfguVMldxPtGPcPHXAPJzHRR6R68=;
	b=olG4fojszxFdQqSZTV6qCTynMs5atM/+6bBaA5iBb2T2q7nbi7l2a1Xn9ag7MKdTOQRf
	 Zq+UQA0RmOzhSLQpD2vJ7utKOu3EqDkZrRbTHEiL4BXTE+AMBkhjb+fENRCsY4ot2jjN+
	 byhelVsg3wEivMopEByVzshbenVZZ5eBQTzoRb+v6TOyjSBXLKxGPN8YNoSndfmNQPh0o
	 TZ/1X/pdmrpWMnu9mFnI+bTElIF6Gs4K2CjiPtvJvBKfynsZgQ1XTmyfFxMvVuu7q45aY
	 5oBrU4X6m6fGn94z4TYMB1n663i4hNUNNYXpI62lx55dXFnRYFdJRkyzs+n5tiuhF8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SKjIzw20;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 116DA606A31A
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 12:39:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SKjIzw20
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE5321F000D9;
	Fri, 25 Dec 2026 12:39:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798202389;
	bh=1YhzYlf5aeos5yDUfguVMldxPtGPcPHXAPJzHRR6R68=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SKjIzw20+GHm24J3RYB1Os+f5h2mt8h1gdueJZNMNLaRLWvv8i+E6/Ppwa8iNJ/cE
	 Q6DWrPr/THQRrXb/DA+OeEvV6Owv9QluOJLNkEtZ5APxQ4yTBuKGkimO2F+dWAutV9
	 lF5kZhmljLUZCfP8TuWIVGMeDwqo7Ztmyyo9RPGU3pQG4McukjAxJL36iTdQBClJkN
	 VCyjDNjBbrYtjHSAK68hJns0poiNMH17t8TH2TxIZ95KOpxsAy7UHmbi4qGwodAIGX
	 Mg3DozKPu6fbHusWzH4sDY/9gaIm7EVphyBEOsJ9SsmfG/sX9xKcrvQnBhCdf6MniG
	 hdbgNFHnn+9EA==
Message-ID: <sashiko-outbox-288244@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: typec: stusb160x: free IRQ and disable vbus on
 teardown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cong Nguyen" <congnt264@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261225123105.933655-1-congnt264@gmail.com>
References: <20261225123105.933655-1-congnt264@gmail.com>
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
Date: Fri, 25 Dec 2026 12:39:49 +0000

> stusb160x_remove() tears down the partner, port, role switch, and
> regulators before devm frees client->irq, while the IRQ handler can
> still run. In stusb160x_irq_init(), error paths also leave the IRQ
> registered if unmasking alerts fails and leave vdd_supply enabled.
>=20
> Mask alerts and free client->irq before tearing down resources in
> stusb160x_remove(), and free the IRQ and disable vdd_supply on error in
> stusb160x_irq_init().
>=20
> Fixes: da0cb6310094 ("usb: typec: add support for STUSB160x Type-C contro=
ller family")
> Signed-off-by: Cong Nguyen <congnt264@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225123105.9336=
55-1-congnt264@gmail.com?part=3D1
