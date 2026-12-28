Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455280;
	b=tSHj01domd0687FxS0DSiyI870Vp1a6MpGLQIrs8wdUhiLnjStoklkQaA7ntR1YaQGCK
	 ajLtqTbYPPNjQAY5M7Zk7qgkwh4SWUlfeN96NziMiYKkUM2lkjCXKgQvypnBbZI9BTYfO
	 KQAZkoa0TyvqEkY8rQfqUp3D8LGprYtZKqxjXR/MK1/sB9uB60ve8n5DaWOvVsqknUpRo
	 ydUfwb6C3Ua3WLMBelLtwXAJaVXnfSOV6ZH49XGpTY6lvxak0ATJmr1opsrGKPZ2TS9fR
	 8qtGfC0zP7d0l2R9nM9zXos0DH15JBinGPZINAJ4krs84HnHUnaXkj32lOtDJgHnbcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455280;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/zSzjMFluQ0B4fzD4bDv80Gv6ThStykgkweZM0RHTqE=;
	b=GLDVQ2BWmm7q8YNU9HWnutHkO9eIV8kLz6+B17S52+FnlZnpyQNTC9QziKZxkLS6VBUa
	 Yu9AVHBeIOxaACGSjnga7OquZMcUsqlhpoxEAg+LPUpoTBEOk1w6D5mv/uG6vXpgD4k8G
	 Mcy2GFs7uaAQ6YJOVYtOFB9/SkMXzVVnjqhGzN/GnVIcgrD4WQoRqZDUkE/MRS88I6gIl
	 1859rX97pz79NWlRjWuvHGGcmyQPMkuYRRwoSip/RcPMfAXO+ukTbvlj3faDo/TgihMs6
	 cDYi7IgYCqToH1WbL4gmGNIVE3ptVfg/QpTQNuNTcEO2aBburGqxO/UEDp7+PKwh6YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gHuUIsSY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0577606A683
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 10:54:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gHuUIsSY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53A791F000DA;
	Mon, 28 Dec 2026 10:54:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798455279;
	bh=/zSzjMFluQ0B4fzD4bDv80Gv6ThStykgkweZM0RHTqE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gHuUIsSYyu2wh+uCyNFZf/94VjjUaI24SBVN5qKGB67wdbFNd9UaZcnR7F+SRP3UY
	 FQQAg+v1ZjJyRoRL4XLuBsNvikcDINqDfbmk0ep7x3OlyqHAVN6ixY1vQaCB3wklTo
	 S9b547uH9wnMnAkkSFnIiexTjlJqakzYo8PoECUSlQfuoa4PejIGCBrALpQqegM1Ut
	 xf+X7eQWK3fEiJ6q0LTPHaPk9MfwtmwvZfHRQgyT3RHPKIdvO286CNCpc55qNaoZvJ
	 ZX+w875aoMFNinM+w5HocjNl9niWXJLROkQC4KjEjrU3QhiW2Tdcqwp+6B9/9v9/Pa
	 DSceN2VYPH9Zw==
Message-ID: <sashiko-outbox-290249@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: dwc3: Program eUSB2 UTMI opmode in host mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Faisal Hassan" <faisal.hassan@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261228104540.2483332-1-faisal.hassan@oss.qualcomm.com>
References: <20261228104540.2483332-1-faisal.hassan@oss.qualcomm.com>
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
Date: Mon, 28 Dec 2026 10:54:38 +0000

> Some SoCs, such as SM8550, pair the DWC3 controller with an eUSB2 PHY.
> With an eUSB2 PHY, the DWC_usb31 2.20a user guide requires
> GUSB2PHYCFG.eUSB2OPMODE to be set in host mode for USB2 test modes such
> as TEST_J and TEST_K. Without it, D+/D- can stay low (SE0) and
> compliance testing fails. With the bit set, the controller changes
> opmode and utmi_txvalid on the same clock when opmode switches to test
> mode operation. The reset value of the field is chosen at core
> configuration time, so it has to be programmed explicitly. On cores
> without the field, bit 14 is reserved and read-only, so setting it has
> no effect.
>=20
> Detect eUSB2 PHYs through the PHY type reported by the PHY framework,
> and set the bit for each USB2 port whose PHY reports PHY_TYPE_EUSB2
> from dwc3_set_prtcap() when it enters host mode. This covers fixed host
> mode, role switch through the drd worker, glue drivers that manage mode
> transitions themselves, and the resume path that reinitializes the
> core, as the controller can be reset across it. Native OTG programs
> PRTCAP as OTG, so set the bit explicitly when the OTG state machine
> enters host mode, including on resume. The setting is only needed in
> host mode and is optional in device mode, so it is left as is when
> switching to device mode.
>=20
> Update the register under dwc->lock, as dwc3_enable_susphy() does, and
> take the lock around dwc3_set_prtcap() on host resume.
>=20
> Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228104540.2483=
332-1-faisal.hassan@oss.qualcomm.com?part=3D1
