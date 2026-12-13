Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181232;
	b=zodQl2AeJMC1UN0VYRBOUIoUZpx5WbaaOusbKGvmaUOrBRH8E9YUfb3HM1dHoQc0KoF/
	 U6dA/DucoviyJfQVQaUbuk3+atBaqtvryIegcWafwi4n+NBuKxen9Otq4LLuh4+fBHMaT
	 nkDVpigKAFYAN38nq0B6nOXXtC8AfsUm6mhCsnYftl2xnMHEIUKgH3J76vn7pFw6HyiAo
	 5cpPV6yIb/dpd7m4FfupZte93RMDD4ihsODYayvflNUEQbVoow8iatcIVYaYT+5nZQyK/
	 nq+pJ9S+BgljGv6TJKpgeok6qTD8fjGnRTwjJViw5F2+APSV213jApCiAEYWYdUbIRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181232;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oHzommMjSv+1iLHziLGtIbMkH1hSSBbDTZs48YgtTbg=;
	b=1eSVK5u4vdGD+ytB2YoOCnn/DMBANV03G2LrT3sRmw4G/xf1CLanLaZZ1JDmHx5l4h8+
	 j4O/JYJGEiU4QFvA4P6opz1vlfcFQcZGhBkYJh2bI/PGOsNJ+qLokWxd1u1OJ1nZSNjat
	 whwKT57XHHA2x6ofXrOJgDYYEJ86WAlE+UuorfQZZCpA4h7q5dTXZ4tTnzYhMMEahvZQf
	 86cQ0z92u3ytEFFMvVpxlUArx+RuKO6BesKHoFMpzk9wclNLPfihe0lCOeYJUdPu/8/Oy
	 xNCYFGAX0it2P10uf6tQSqLxevJtE0JY07Zrq/sHnu0NVeZ7ZjaWdR11gMqZBP/qEVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FhHdER0g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B6B6606A31D;
	Sun, 13 Dec 2026 17:00:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FhHdER0g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCF101F01562;
	Sun, 13 Dec 2026 17:00:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797181232;
	bh=oHzommMjSv+1iLHziLGtIbMkH1hSSBbDTZs48YgtTbg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FhHdER0gPqJtv4gFPvO4Lccjm2WKccDBLGzr1WUzz32/uZHyvYddbt9m+qb0EoaO+
	 VLrvq6RfCiuaAadVOf5UkKrVgCk85/5kZ26Luq1WGYk3TYEPTSC+nhIPXxVzVlNfAT
	 g9Hn+v6Y/beonGxc1RKHLfOyHjQNHr47M6x7EpXN4A7qIIGw5qarXVPy/Teg+XqAsZ
	 3pe0Ri9Y1/HdQ6I3LIQO0LrRzPxUNr68qwk+KWDPG/igmAg6I0ZMvxz7DOzFmBZ7/e
	 tLHSN25MQqyPcN/dsuOCFebsyO5c/bhEEhy59ACIhun89t0UvlikAIlGIgJGAhvFqC
	 5ydaAlo97v6Fw==
Message-ID: <sashiko-outbox-267013@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/5] dt-bindings: phy: mediatek,xsphy: Add
 mediatek,force-vbus
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261213-aries-usb-v2-3-0ed499698d2f@yahoo.com>
References: <20261213-aries-usb-v2-0-0ed499698d2f@yahoo.com>
 <20261213-aries-usb-v2-3-0ed499698d2f@yahoo.com>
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
Date: Sun, 13 Dec 2026 17:00:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: phy: mediatek,force-vbus describes driver policy,
  not HW wiring
--

commit 344c0b5b32a8c26c99e622746e86d8916a4d4c92
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

dt-bindings: phy: mediatek,xsphy: Add mediatek,force-vbus

This commit adds the mediatek,force-vbus boolean property to the MediaTek
XS-PHY USB port subnode binding for boards where the U2 port VBUS and ID
inputs are not wired.

> diff --git a/Documentation/devicetree/bindings/phy/mediatek,xsphy.yaml b/=
Documentation/devicetree/bindings/phy/mediatek,xsphy.yaml
> index 439015c4e854e..d49011a8dc69e 100644
> --- a/Documentation/devicetree/bindings/phy/mediatek,xsphy.yaml
> +++ b/Documentation/devicetree/bindings/phy/mediatek,xsphy.yaml
> @@ -114,6 +114,13 @@ patternProperties:
>            eUSB2 repeater PHY connected between this port and the USB con=
nector.
>          maxItems: 1
> =20
> +      mediatek,force-vbus:
> +        type: boolean
> +        description:
> +          The VBUS and ID inputs of the U2 port aren't wired, VBUS is se=
nsed
> +          by a PMIC or charger instead. The session signals then follow =
the
> +          mode the PHY is set to.

[Severity: Low]
Should this property describe the physical board wiring instead of a
software override?

The name mediatek,force-vbus encodes a forcing action rather than unwired
pins, and only mentions VBUS even though both VBUS and ID are unwired.  The
second sentence also describes driver behavior rather than hardware
topology, contrary to writing-bindings.rst.

Once merged, DT properties are permanent ABI, so a VBUS-only name for
unwired VBUS and ID pins is ambiguous if a future board leaves only one
unwired.  Naming it after the missing pins (like renesas,no-otg-pins) and
dropping the driver-behavior sentence would keep it hardware-oriented.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-usb-=
v2-0-0ed499698d2f@yahoo.com?part=3D3
