Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721880;
	b=bl6gPNiR7YXivHdStD8hYR09LABCsaLW7nyIYUgLdPr2yWNEem/qDysQzTahzFkME9LC
	 XSCV9l87uxIeQn1cp2CueFokAfBQV1hK/8J31lprY2x4l3A2aL8cqrIWu+aimOKWCoS5R
	 NWMgwJCupRTUTdXTkEl/K9XjPF1L158exgi5FcehRcFRotUV4qXkQz4FbSTNtpmLRNSa6
	 ENeN4uNYFMV1Znwc2KzVM6KvfIH2uTO1UmEABREwHt0dCIZ4Jbgehu78BYKot7viGcLkk
	 XQT1PG3UqyzD2TXdhTV2u4DnUOr3BbYios79UHpqW6yAjxmOTK1v41HZ9fBmMXIAJhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721880;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YWL3EOCA5mlasZ1tyZXt5LJ7rtytOxZiiwSxt/y5ZbI=;
	b=n+6Nc6ress3Uc33eGMtXW4YS8xCHcTGIcdTg8oY0AYjH777Ov9VUdMb8T+EFFHnrErfs
	 qwfHszijVHu4cIkn4BDP1UvLZRy4PO0RivuieIUqXLChXjNlkgdhNa2zbiSj5vUVP/G02
	 0b6TYIpKQlvDaPBWraBWm2qwN8ykXfI3bfcUH0ivt441Pmx00yuwZlLIvgSBVcqrZh+hj
	 5VAs38pb7avyBarNlg5e/f4jA/fN1nuUiJL0htyKFi/H7mEqPqgjifmOkcyV4lj0B4Thn
	 lWHL8wclVyBevUPR7daLq0tfIiKLvKa+p/ncZG7Wby37bj7N/f3qvFfx4ANsTMjF5rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=flmUcTbE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8BD2606A31D;
	Tue,  8 Dec 2026 09:24:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=flmUcTbE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58DB41F00A07;
	Tue,  8 Dec 2026 09:24:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796721879;
	bh=YWL3EOCA5mlasZ1tyZXt5LJ7rtytOxZiiwSxt/y5ZbI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=flmUcTbE4ugTg3jz//WQLZAQjKOlc0e1UK0STGKH8g5DYC/zyX0+bszFOl17f8K56
	 rtHVtkAQirGXbFr6BHyIfOHtiTtT55L0Fq/zBYZsumUkRqQHRJjkb8WWfQRxbsj2wX
	 2aNNo4CWKLI3OrRPZeWXvSCJF/ZpkKvkYgQ3SxZXfP7TyYAPtXQW4W9p/kS42W9QSR
	 +CJkbSs0miv/DIFKjlr66MfHZ61eOxQ3Xpn5arI07qXIE71x5R7IN6AIyL8PKT2aj8
	 DmxV/hADG6Uq+bEKJ/1ZJ4GAG/hs07RmL/NRNE+E9hmwa5+Rc8grQ9CJdtjwhlm5/V
	 zdoqg0+OaYepA==
Message-ID: <sashiko-outbox-256071@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] dt-bindings: usb: microchip,usb5744: add support
 for USB5734 hub
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Stein" <alexander.stein@ew.tq-group.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208091821.1454137-2-alexander.stein@ew.tq-group.com>
References: <20261208091821.1454137-1-alexander.stein@ew.tq-group.com>
 <20261208091821.1454137-2-alexander.stein@ew.tq-group.com>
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
Date: Tue, 08 Dec 2026 09:24:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: usb: microchip,usb5744: allOf omits
  microchip,usb5734
--

commit 2c82fed9e0dcfdb0b04507a6003b51641a3818f3
Author: Markus Niebel <Markus.Niebel@ew.tq-group.com>

dt-bindings: usb: microchip,usb5744: add support for USB5734 hub

This commit adds the USB5734 hub controller compatible strings to the
microchip,usb5744 devicetree binding schema and updates its title.

> diff --git a/Documentation/devicetree/bindings/usb/microchip,usb5744.yaml=
 b/Documentation/devicetree/bindings/usb/microchip,usb5744.yaml
> index c68c04da33998..6991bf5c540fd 100644
> --- a/Documentation/devicetree/bindings/usb/microchip,usb5744.yaml
> +++ b/Documentation/devicetree/bindings/usb/microchip,usb5744.yaml

[ ... ]

> @@ -22,6 +22,9 @@ maintainers:
>  properties:
>    compatible:
>      enum:
> +      - usb424,2734
> +      - usb424,5734
> +      - microchip,usb5734
>        - usb424,2744
>        - usb424,5744
>        - microchip,usb5744

[Severity: Medium]
Does the allOf conditional below also need to match microchip,usb5734?

Right now it only checks for const: microchip,usb5744, so a
microchip,usb5734 node falls into the else branch referencing
/schemas/usb/usb-device.yaml.  That unconditionally fails dtbs_check
validation because usb-device.yaml requires a usbVID,PID compatible.

Skipping the then branch also leaves USB-only properties like reset-gpios
and vdd-supply allowed on microchip,usb5734 I2C nodes.  Using an enum with
both microchip,usb5734 and microchip,usb5744 in the allOf condition would
handle both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208091821.1454=
137-1-alexander.stein@ew.tq-group.com?part=3D1
