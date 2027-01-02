Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798899952;
	b=1V24gGIPdapqZ/y7J1Ck86XpXxV8nUtJSpwrA0M66gs9DXTahPwmKn81jU3pUf2CnTHG
	 keSRvLp0ZLVvRGbeK5c+u8tfdIobZ216HJTns/B3tHMN9p7IxV2S0JBSlmJJ3gG3hpG+0
	 WLUuZpQgInUIuWKfN0RjMJR9zVatiRtz0fGikR85rs3YZq+XH09J7f+xzw5IE02EJAwDI
	 XW94sZ0MpPky84eRdgF+rxvMGJsbZQDm0a6hsmvkDYYamX20pCdHKn1aIHqcjPOu5T9vt
	 VKZGzDLinGFJkpxdknc45eOPS3D8bmRrAuKb+VjwJpY5nUhuEv+GXGYnzuaixYtXAvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798899952;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gChjk9AJIgwZ145aTCQbW0ZsmDchpA+WO+uEz5UJhXc=;
	b=0XfcBuvwJqVKLjOmJYTqff96bkN3sHj0wUUHGEXBFjVmcUrErSS7kUFSvZKglN0UQGKv
	 GQs7O19MoUQBKgFT3kHIVAADUW8kYs8H1nB15X+XYrRjzH9O3XSr6n18LUFeINB2ks9td
	 pL7ifnCjG8iLzUpLifUqXe6HAcrAkcqJqSGrBh0BSpruqCazdckpvZ/mww82Wneid3fs2
	 Nv0FMJN0M7SlJVq8g23WM+dlNiS7gbpxlrwivfy0dZ6wHX5mGAXF/ZPMregzivU0Frq9w
	 1T9nlcr6cvdWGAj3xKSeU7MdU2CdxUrY1XqrzRwTopZOx/UktSzCriX8koBYHNDJHCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bB38Hdry;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59B77606A31F;
	Sat,  2 Jan 2027 14:25:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bB38Hdry
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A73741F000C4;
	Sat,  2 Jan 2027 14:25:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798899951;
	bh=gChjk9AJIgwZ145aTCQbW0ZsmDchpA+WO+uEz5UJhXc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bB38HdryzRYXwNWT9V0RYiiyqwPkxNCajWmnRLfbjEG/OBUDtFVWklRC/Fxhb+Okf
	 wCGfcdDXTZskizita27n/o+Vuadp9sbG1uyB5jRGiZdACpKr5uNMtT3V8ZzPCbBJou
	 Zdvz2m5p/iVkSwxiYMl/tspFFCc4K8eFR8OSb0iAan1iATyH99y8pbVKaIjTdY17Ze
	 w/mea7RdQxWDhrmJrDWlFYO4V64LRPG2bD/tHa9O1QNbT22XI5XPbuSrnrnbQXukzm
	 TH4VjpdXuLEzVWFNlJ6xx1PXjjQqpBsSz3iPiL8cw5sbI3vcNWsKO650TSuGlQkrJw
	 cD4cBhDQYrtKw==
Message-ID: <sashiko-outbox-295528@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 3/4] dt-bindings: usb: fcs,fusb302: Add a supply for
 the sink path
Reply-To: sashiko-reviews@lists.linux.dev
To: "Utsav Balar" <utsavbalar1231@gmail.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20270102141828.202b095509efcde9@lapis-mainline>
References: <20270102141828.7594e14f3b2b21b3@lapis-mainline>
 <20270102141828.202b095509efcde9@lapis-mainline>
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
Date: Sat, 02 Jan 2027 14:25:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: usb: fcs,fusb302: misplaced and inverted
  vbus-sink-supply
--

commit 5186cbe0192442c04d4dc74ff7e9246043977a80
Author: Utsav Balar <utsavbalar1231@gmail.com>

dt-bindings: usb: fcs,fusb302: Add a supply for the sink path

This commit adds an optional vbus-sink-supply property to the Fairchild
FUSB302 Type-C port controller binding to describe the switch between
VBUS and the system used when sinking power.

> diff --git a/Documentation/devicetree/bindings/usb/fcs,fusb302.yaml b/Doc=
umentation/devicetree/bindings/usb/fcs,fusb302.yaml
> index b396ea0ab10c0..887f66e7bd90f 100644
> --- a/Documentation/devicetree/bindings/usb/fcs,fusb302.yaml
> +++ b/Documentation/devicetree/bindings/usb/fcs,fusb302.yaml
> @@ -22,6 +22,10 @@ properties:
>    vbus-supply:
>      description: VBUS power supply
> =20
> +  vbus-sink-supply:
> +    description:
> +      Switch between VBUS and the system, closed while the port sinks po=
wer.
> +
>    connector:
>      type: object
>      $ref: /schemas/connector/usb-connector.yaml#

[Severity: Medium]
Should this sink power path live on the usb-connector binding instead of
fcs,fusb302?

The FUSB302 has no hardware interface to this switch; it sits between the
USB-C connector's VBUS pin and the system or charger input.  Adding it to
fcs,fusb302 ties a board-level connector property to one controller ABI
instead of sharing it across Type-C controllers in usb-connector.yaml.

Existing bindings such as qcom,pmic-typec.yaml in commit fe2195b019f6
("dt-bindings: usb: qcom,pmic-typec: deprecate device-specific VBUS") and
mediatek,mtu3.yaml deprecate controller-level VBUS supplies in favor of
the connector node; vbus-supply here is only a legacy property.

Also, a *-supply property denotes an upstream regulator supplying power to
the device, whereas this path conducts external VBUS power out of the
connector to the system without regulating it.  Modeling it generically on
the connector node would avoid locking in inverted supply semantics.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102141828.7594=
e14f3b2b21b3@lapis-mainline?part=3D3
