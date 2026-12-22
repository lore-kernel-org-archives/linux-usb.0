Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972822;
	b=L4AIsjLk0IRPo4SUYyV6Zg+8nOY8hye8116l+qsZTtockdIgLIz5WgtQZxzjYgRHk7hK
	 wFwViNsahlFrHfva+3yFD8808TQuu+E8h+KCqnnXyqUs/9E2m4m3p1WrvA4GaUbdXNTgH
	 9Uyhoc5SRlRi/V6+PzXlbLjDxCstC50y+rtiKItMJWIKIK6Y7QY++GiFMSSNFyGDbfLm2
	 FJ3QttXbHX9THIvwkvbc7nHjsbFBIDOP/F6GDUaWrV1V4O0QG5i9UgM7XqaUfc9pUQUg3
	 lIP3Ur24yiGS0kPOKohpckkWx0FoVU99+QXjmK7NIY+RIX3CT7LIAZ78Hr4Hv7u3GUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972822;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GU2lvgh1kFNNFBOkoD9Xw7cNf88bCz+fZd14+TB3GmU=;
	b=y3AMoN4xxXrfvOidtELYIA600IMU5mpBwxAJb5DMuS9U42DXQNaA/FLwgDCLtebb9f5K
	 qjiBJGtAifBtD593E4Y+x7Vxc/Ls/tPP9yhIFTma7PyG1LsWuSh1uoAD7gwp7bpAa67AP
	 E6+5n4A7BF/So3xzE+GY7s163Qhnn+3fl8zV8+mS50oXo/w4ugkMmSY/TNZ/Vh1IcS6Iq
	 zzmHnCqJ21Uzl0jJj52SQm9NOmzYUVfSGiNTT31sX/kOYMMNJXYHGd2KbmtP3VXScjSFR
	 qMg0/nGwKEKjj7jWNsGnF/QDCJcqLVAjJtmrKipWrEPSenWCfn8m0X/Kd+vfxCoPcQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P37yssa9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0D54606A333
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 20:53:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P37yssa9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 679A01F000DA;
	Tue, 22 Dec 2026 20:53:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797972821;
	bh=GU2lvgh1kFNNFBOkoD9Xw7cNf88bCz+fZd14+TB3GmU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P37yssa9JTy9OQ+uhMoyEn47jGkSQ25DU1nfAC8pPhAsTIcv3spVRrrXNK5CcKMyU
	 /E8ehK8RterBcQXP1bp/r3OtrlfA3OS1PUys6IlazS1ba+9QFDJl0vxFHwJsYu7YTY
	 voMrfUv5e+cs89yHiLfb2aiTcOycoyBWQQLNDdmXfRfpVRZqOn0FYNe3pr+6eO6D7i
	 xC0a8XZwwWuQnOe+zNdwyrO/DXEebpG46mEhkG6h1PVp0Bd4up+kaWx/jQTTKnjxWJ
	 a9IEEK8TlsxWk8MAoKGzce2jV8nu9GM2G2GLf+YmIwZ4I+sQZZXe86NKFZ6LAszslF
	 S6MXHfW743gLA==
Message-ID: <sashiko-outbox-284976@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: dwc3: qcom: Base vbus override on the next role
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Glathe" <jens.glathe@oldschoolsolutions.biz>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261222-usb_dwc3_vbus_override-v1-1-1b4c7948b255@oldschoolsolutions.biz>
References: <20261222-usb_dwc3_vbus_override-v1-1-1b4c7948b255@oldschoolsolutions.biz>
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
Date: Tue, 22 Dec 2026 20:53:40 +0000

> From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
>=20
> dwc3_qcom_set_role_notifier() decides whether to set the QSCRATCH vbus
> override from the current role instead of the role being entered. Leaving
> device mode clears it as intended, but any switch away from host or none
> sets it, including none -> host. A dual-role port that enters host mode
> through the role switch then runs xHCI with UTMI_OTG_VBUS_VALID,
> SW_SESSVLD_SEL and LANE0_PWR_PRESENT forced.
>=20
> On the X1E001DE devkit with usb_1_ss1 configured as otg, the root hubs
> come up on attach but no connect is ever seen on either the USB 2.0 or
> the USB 3 port, while the same port works with dr_mode =3D "host".
>=20
> Set the override only when entering device mode and clear it for every
> other role, which matches what the commit adding the callback describes.
>=20
> Fixes: 21188e8d6d75 ("usb: dwc3: qcom: Implement glue callbacks to facili=
tate runtime suspend")
> Signed-off-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-usb_dwc3_v=
bus_override-v1-1-1b4c7948b255@oldschoolsolutions.biz?part=3D1
