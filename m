Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796148136;
	b=Jno7HhWe29UZpDXv/Hk4jGh+KtcGME8kQgCVaGEKNfdW050yR161CSvrkAQBgOu/3l6x
	 WuG/prQOlGQG6oEU/HVtwuSNnQGvmA0Z6RlZcdNav1oU3HcV4+KERGhsY3N9xVtcdyvji
	 8xoXp82D9MfOYej2sk+xq/qtSHimPyDg5RR1JtO4vtAsl4J1D6AEGhWLkKObLm8mE5BQO
	 3R7H+gZ6SgnOpp5QMOSH3tbixunkmDfqir4g9hGQaIAUWsVU8XHY6fjjt5nliMc2qQBln
	 BLOP6qECzRaJKdxvxNAhlqRcOTNGHTKYxwQqGUV7SA4chnKlnz3pMioIMNeY5nyuGYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796148136;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=i3fmyCN2egFC0BMmSKVnp4yhHVfD2zgDGVShAIR23IM=;
	b=PB9pWHMMRdR2oZZzPVy74jbZonhQuGWgD6NGoml+gYU5bGHC73s+oWnjoZFfDAb/Htl6
	 lmK9mqwjkEhQkrvSJe3ahexZnblZgyLQOFtlqtj1ZSA+MZXnvOgMUpWf2ECa8K3U4M+lu
	 qEVXmmfeI54Irb0mvSIgYaNU5OVXMn97WK+BNrgYb9dnDlsGM2qZosGVRr01AyKyxBCKw
	 a1ySPQHJZNv+UqiROQURC7zH268Ee29dPQ7ypWFLYW3Ax2goHmCnsyGwxojVj3Hza6bF0
	 vBR+2S9AU4MfSgOJA69+kz8r8IJ2ml1/Y/MQNQnPJBW9TmI9Hi4NfATSOjJ26LMa/jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j+4Q+6tA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB531606A31A
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 18:02:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j+4Q+6tA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 462A51F00893;
	Tue,  1 Dec 2026 18:02:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796148136;
	bh=i3fmyCN2egFC0BMmSKVnp4yhHVfD2zgDGVShAIR23IM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j+4Q+6tAS3KOoPfK50ElsC5pPIshngP2cbBfJcPGfeFSfP/ftjz744GgbRy3tt15n
	 Zhyz332mxAG8Q5s/qFtiXf0VLZUHJ4PYRgCuCM8Wi+G0bqqhmyCqbuqmthl0IqwOo9
	 5k1GxPVdwssMENFJOeWDCdhW6dydMb5L+v66sSHyV5NAUHLp7YKTFOP859ldLHJSze
	 l1NI+GsUbL2oNZckRd62Qy+/8jaa0Ry9vMB+pXRDvnDIq1/y/HTJ6SuBF1ybaFpOlq
	 qX0ivvbK0dmA2gydXoTOSvrtNYtvAeCUFkO/VhjQvsE9fITa2BE6CaUOHvUA04Vq4V
	 E+r848DFWWsKw==
Message-ID: <sashiko-outbox-243927@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] xhci: pci: Reset AMD 500-series (0x43ec) xHCI
 controller on resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Munique Feitoza" <muniquefeitoz4@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <179614798712.33165.6390246372882963885@gmail.com>
References: <179614798712.33165.6390246372882963885@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 18:02:15 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

> On an AMD A520 chipset USB 3.1 xHCI controller (1022:43ec, subsystem
> 1b21:1142), resuming from s2idle fails Controller Restore State (CMD_CRS)
> with USBSTS 0x411 (STS_SRE | STS_HALT), forcing a controller
> reinitialization:
>=20
>   xhci_hcd 0000:02:00.0: xHC error in resume, USBSTS 0x411, Reinit
>=20
> Add XHCI_RESET_ON_RESUME for PCI_DEVICE_ID_AMD_500_SERIES_XHCI (0x43ec)
> so xhci_resume() performs a clean host controller reset directly instead
> of failing CMD_CRS first.
>=20
> Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179614798712.33165.=
6390246372882963885@gmail.com?part=3D1
