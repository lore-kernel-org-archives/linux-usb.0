Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038609;
	b=355IQzkIK5Qr4kLvvxumuQD8jR/dk0L4FImdbrNybNSjm7jbJS5iOqkROVBqIqoHR3f6
	 g95PngV0lqAa+ExTJx4gt7gHhIlgQ5P8sJA7sZVW+5jG/1oHyjudSic9glZlWc/dzA52l
	 S6bt+CUwsimALlxMHm0t0IIiQg7H5tsIJzC9qeZO5P0skXN41EPENejdlAM0nWruvwLBi
	 Vbf/rheAnWJsEGEjUTOWBfUzlnaWxPi43yXZWt17W6zUJ2kCVw6uO/A8XM/1lW9BrWBQG
	 ljwMdkGKvLhUDG2U7UkALpfcQUeJwNu86NeMhDye+BU1yiDKcepstO8NQSBEYKNx+6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038609;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=TSfvWK2fojBKim4ErkAM+IGSpYTaoi34GarM4k+DyVA=;
	b=GMh89407HOqIA2N453qXD7+PoreIK89F375z2j2K0qpJaEZGxaPmhe61u1p2XJ4F4646
	 iUjgTibPnPn21QW6yL4L6GDOR/qEv6iMXy/pBVAKV70+eECoLlQKo8p5m1LKoXOWHi7jI
	 pW/TyZS7pLrXLTvMmGSMmPWBJS2Og1cUaFVrTvH1WFNd1Y12/6uG6JDqgg1kcxss3R/9t
	 KGg1cVqEBuaiU6eDOaM14kTnTn1sxC0jSzc4CgOrJu7lZTbwVI4p1h4RNCY4C8TG8q2rl
	 DEuBuKbWYKG/M80SLGSPbEzI3Kyf+oR8lxPEED9PM10qL3kRMeAAY+QcJj2nycm9Yqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BJ3GeJcq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC7D8606A32F
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 11:36:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BJ3GeJcq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1FB61F00896;
	Mon, 30 Nov 2026 11:36:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796038609;
	bh=TSfvWK2fojBKim4ErkAM+IGSpYTaoi34GarM4k+DyVA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BJ3GeJcq6/zWNqT4T0wvrN/VzzzdqiDGNuO1vVujgxsh+7M74WtOQ029WjZvS0xU2
	 Z3G49sxnZvncH2l6igwLpYDml5jy5NoAjVSIRixNwrUpxGpnefcAWZCuLJKSFJWli7
	 4Gk+hJautyAEGh+BjTH3NWZhu4fRluzPIE7jV1jsWLjQ8VEUGmktxU4I39pd74EKtF
	 mKet+TP1LDsP33OLU6zhbX6mzJni3JPtDUfhGQxMdzX11xyQKjiPOGHNqoUs/W3lpg
	 vUOn4xZundJoHbdYONUq6qS/kh3idcmrSLSHxfsekrJENipUPeQ8SNyCpgoHF7z93K
	 LqpFbq+vqnU4A==
Message-ID: <sashiko-outbox-240963@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: qcs6490-rb3gen2: Fix GL3590 USB hub
 port numbers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chen-Yu Tsai" <wenst@chromium.org>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261130113021.611298-1-wenst@chromium.org>
References: <20261130113021.611298-1-wenst@chromium.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 11:36:48 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

> Per the USB device DT binding (usb-device.yaml), the reg property of a
> child node under a USB host controller specifies the host-controller
> port number to which the device is attached. On an xHCI controller,
> ports are numbered 1..MaxPorts across both USB 3.0 and USB 2.0
> protocols.
>=20
> According to the Renesas uPD720201 User's Manual (Hardware, Rev. 2.00,
> sections 3.4.8, 3.7.2, and 5.2), the controller exposes 8 root hub
> ports with USB 3.0 SuperSpeed on ports 1-4 (USB3 Compatible Port
> Offset =3D 1, Count =3D 4) and USB 2.0 on ports 5-8 (USB2 Compatible Port
> Offset =3D 5, Count =3D 4), paired across connectors C1-C4 as (1, 5),
> (2, 6), (3, 7), and (4, 8).
>=20
> On RB3 Gen 2, the Genesys Logic GL3590 hub enumerates on port 1 of both
> root hubs (connector C1), so its SuperSpeed half (usb5e3,625) is on
> [ ... ]
> not tested on actual hardware.
>=20
> Fixes: cde64269eeb8 ("arm64: dts: qcom: qcs6490-rb3gen2: Enable uPD720201=
 and GL3590")
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130113021.6112=
98-1-wenst@chromium.org?part=3D1
