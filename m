Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797160522;
	b=2M/Tt0Ry1Zac6UVxZShT3sAfLKjD7ypc5iSuE6iUkczm0hKoVElkHDznMKAbg+QpyHMf
	 QvDsHi7u9+mdHgDWGLnKtIQ5WRfJB9II+6FtNY/ZXOw76Jg13W7yXl3zZIVGdidlYqiXg
	 ump+2d9xjI77Bx5PgGUD6SZeTxbCST5V3OvhP2jI3FOwX4cZHXzOmKylCSnCU4QMzP2b9
	 UzIi/Hn2AG8zo6y1hmHN5JSdHO6WhTsJdfxQmVyUOPsO4zQ5J8/uv+i+qSnHRomfm+y0V
	 7gpaxy/LIldUVYdIo5PGqmQEnwd6n7F3FAp1h8ptYRwpMwbVszV2eSd0gcy8DAj6Z4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797160522;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=AaNKCGnDjPalEAXPirdk0QzZOXzY3D3OdQbE0SRnaLo=;
	b=wt4KP2pSvbLvRRAhncrfwr7njYi1a1w84LEc+UYGR9JtIyevu8G80I/hgo6mdKULbUwh
	 mSZ6LqPkQi7qEfZ+kgFHIbqPh8PLCUzU6/A9rB/EU5HUnWPgnokWwBd2R9u7EvrLolNVN
	 v/aFPZFjtKG7lK8NZnr2NnItGz+lGOjy9mnVVySP6YAJc84dZn5N8en3lSaOCsP6g4psY
	 JYhprR5q/IXnNWO8QT9kbobi/lC2dp+sNdk1CEuABp+DuQ+IL8f7VPbv6gaWFFDVIFJ/l
	 C8n2Scl746rpkrdz/UWtGXVsPySxYuBX7H5LqWKvB1ERclGhGqrsG4WNMf44Bjzn40w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=O+SKfVws;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=O7KgYDcN;
	arc=none smtp.remote-ip=202.12.124.142
Received: from flow-b7-smtp.messagingengine.com (flow-b7-smtp.messagingengine.com [202.12.124.142])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F1F9606A32E
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 11:15:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F1F9606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=O+SKfVws;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=O7KgYDcN
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.stl.internal (Postfix) with ESMTP id 46D2A1306718
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 06:15:21 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Sun, 13 Dec 2026 06:15:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797160514;
	 x=1797164114; bh=AaNKCGnDjPalEAXPirdk0QzZOXzY3D3OdQbE0SRnaLo=; b=
	O+SKfVwsJAZhrQV+xINnYeuHaD9rgUZ5qZjPntpXm7BehxtSEKED2SdEV10us6Mt
	DtPVMnuzE/I2LrHaUmy02ctHna0Ayfugs2urHWXhKBmw8nna+nEj88auEgixXNuU
	YXG968MjHBXJ9/LqOMo9HPJ10Let4Bf1g8nw2KIBRxmppyxgIAfE6ftmUzVycDrA
	zQV6ZW5TNSGXdI94zBsbKHKcf8WiFTJBESxzV0p8WIUFL3itWf3p59+FU4xcEoke
	r7PzOOODRq9aVIbadZK2VvSHTMdLDnp8ViSAqNT9YswYvhel+Mk8gnRFh21LZDQI
	0Z7iSsTrxCPBHHg+7bArSQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797160514; x=
	1797164114; bh=AaNKCGnDjPalEAXPirdk0QzZOXzY3D3OdQbE0SRnaLo=; b=O
	7KgYDcNQQ6Q8htKPaUuuwEHiqltnnA1DwvhELX4aIpH5+1bRrofLGXYyC0CYvwoa
	Y9Um8sJWCjJFj4cAsaKJtBSF2DnBK4U4zQmVQ9SynyZFj55GGAZQuPGBbByp9XJ6
	StITPp9wIAVdHGvfJV3cUGBKeIydDo5s2RCJVQFiGaQcyNne5MeHKXAxPY7XTfZU
	+TflSfveiA06tGeEyVz+SOqpwAgPsVfG8+Yniy3mm/u3Ob1jn/lscGjsiTNAkVR8
	fQt84FToKc841IpvaLXMVC3UOQwxg6jg8soatEWeekn3WwCY5zLw8FXWBzeUX1WA
	tiBvnlQbGHNLPg2J+RWyw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797160514; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LXVzYkB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:XRUF7k9i0IAqoRdxSp390mgs9hvv09kYohKyM4sazPMXKrl
	QPUbXDItSF97VC5G2TyEHs+F3+ZaLx5WRYwRG5b1tbCda+7pKFW2pyqi/EOMNeFL
	0bE2OWtYADWdy+gMrFpYJrC++zK/gtqhCTXGICyrQiHibr7ubkwHDJszMhihUp7E
	M9FgKgzkU9FxrqWnTFVZ9guMWgC1Fj7OEMAfY2Il+w6xXjn8O6KS3MPqmqp9kop+
	czJeeF0fNGj1mbJalRMLufwL2ZWsieYZ3p/dYfzpE0bLcPuYd4FnloqXCpSZ/P+s
	13VBGnLM5c8WpuliZSYWQ3VQ9LGIll8ltGjZLEg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:Mfdn2d+6Kf3MKLDDDupgisPzy0E31Fn/CAYHfE+yF60=:9wV2LeDvO4bET0eunS2Rw/46PDQc6VxQ8N/+ZiF+NmA=;
X-ME-Sender: <xms:Pn4eawyxEYXE-wNOlGcYwL7CK7asBhag9LXd875oK_x_9XafGFBldA>
    <xme:Pn4ea_H9Nwi6RGagAQ78ZseRHMKOWxwq8f2Ps1XzEbjlJnR-6DyQcJ6fcYFynIiRO
    Q1w1Y_wsVOsnnxNpeClMtg-dLXJVhCF0BF1pO8GYzEyH6csnz60m9GT>
X-ME-Proxy-Cause: dmFkZTGTQNR6GHFngLihbOcRYM0A5ILlT12vKCl0o8WVv50wuLtT9y7WIdCdbQAxzfdTk0
    fM7GKC40ykWV/QobltfSiEJZ8e1/6TB5s1msVQOtEHtwEI7tbblIxzIy0rKqYokp2pj/vl
    vtOyJwzVp5rsNWpKoDdWAkJt/ACw6V5plqs6pMUeoI+V1mv3rSmnMGCrRypmOmZSWt/BC1
    alZig4WidS8mF+Pgb2sEmAKCth4UJZ41mbYUcUKnMj5RnsP+Ypa9e2/f6tIBPLizjsPhsz
    gKZgyDEDcQn1MMQorf549MousS7/jsiupop7aj1ZZYdXM1domCYADTVlTCJAnwLuU0j+X4
    r/ebbu7IIWbixfbZFokZ7GJ6dmVmtk8vqFdfmM1nz1LwNXWJPWi8wbELoiCPQasbeBQd2e
    bNgVhLSb4DpmD2Nt3TjQitI8tCAwttjERuPx+N1Uo6NhKjyPIfzyySpOQ+a8LVe5QGNWEf
    WRe8ocAztNRo7l68CjVvSxz3fzAeXPV0HOTmIQvtvrgjA42pNZFKnGKMv3IjWkxcgffkMC
    SSWUCGQHC5pPJ7HO3OhKUPAUZuvloajsTK6yySjDnE7SVYYnF6lzdU85HGeMcLj3nbAq3H
    Kp8J7Eb/qgz4vi2U0v1YqLOTBNOIugHykwyukGT/WoKxed/ktzX84VZQiKmw
X-ME-Proxy: <xmx:QH4ea_8iNcf4M2cqoXCLAcXqGbprZzucpYW8kIf9H5z4sSMx1a_rhg>
    <xmx:QH4ea5-GnVZHD8mnh-UxBsan9IJqye9YGnNDo-lHctFoorCL5dypFw>
    <xmx:QH4ea2Vv51sK6OTyEKss6UZwjFSM0_vsQ1Wn2rcCsMd_RWikqNbwcg>
    <xmx:QH4ea-f-n03Dw7I6YCFuSahb7wy77FrBTatjGN-HqzgMK9njSzXMvA>
    <xmx:Qn4ea3Ld0Wgmx-OhzIcKLXw8_3xq1qBNitCXH6cdwCHGj5uGY0TsJfCq>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 6FCC2F800A1; Sun, 13 Dec 2026 06:15:10 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: A-EUj5bwVk_-
Date: Sun, 13 Dec 2026 12:14:50 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Marek Vasut" <marek.vasut+renesas@mailbox.org>
Cc: "Rob Herring" <robh@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>,
 "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Thinh Nguyen" <Thinh.Nguyen@synopsys.com>, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
 linux-usb@vger.kernel.org
Message-Id: <6bea35a4-280d-4bd9-942c-ef87fb578590@app.fastmail.com>
In-Reply-To: <20261212174244.158893-1-marek.vasut+renesas@mailbox.org>
References: <20261212174244.158893-1-marek.vasut+renesas@mailbox.org>
Subject: Re: [PATCH v9 1/2] dt-bindings: usb: dwc3: Document Renesas R-Car Gen5 DWC3
 xHCI USB controller
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Marek,

On Sat, Dec 12, 2026, at 18:42, Marek Vasut wrote:
> The Renesas R-Car Gen5 SoC contains multiple instances of DWC3 USB
> controller with glue logic wrapper around them. Document the glue
> logic and DWC3 controller.
>
> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
> Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>

Thanks for your patch!

> --- /dev/null
> +++ b/Documentation/devicetree/bindings/usb/renesas,rcar-gen5-dwc3.yaml
> @@ -0,0 +1,76 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/usb/renesas,rcar-gen5-dwc3.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Renesas R-Car Gen5 DWC3 xHCI USB controller
> +
> +maintainers:
> +  - Marek Vasut <marek.vasut+renesas@mailbox.org>
> +
> +allOf:
> +  - $ref: snps,dwc3-common.yaml#
> +
> +properties:
> +  compatible:
> +    items:
> +      - const: renesas,r8a78000-dwc3
> +      - const: renesas,rcar-gen5-dwc3
> +
> +  reg:
> +    maxItems: 2
> +
> +  reg-names:
> +    items:
> +      - const: dwc3
> +      - const: glue
> +
> +  clocks:
> +    maxItems: 1

According to the documentation, there are four clock inputs: two bus
clocks (which are always-on, so can be ignored?), the programmable
USB suspend clock, and the external reference clock input.

Missing clock-names: "usbssp" and "usbrefclk"?

> +  power-domains:
> +    maxItems: 1

There are actually 4 power domains (one for each interface?).

Missing power-domain-names.

> +  resets:
> +    maxItems: 1

There are actually 4 resets (one for each interface?).

Missing reset-names.

> +examples:
> +  - |
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +
> +    usb@c8800000 {
> +        compatible = "renesas,r8a78000-dwc3", "renesas,rcar-gen5-dwc3";
> +        reg = <0xc8800000 0x100000>, <0xc9c54000 0x2000>;
> +        reg-names = "dwc3", "glue";
> +        clocks = <&scmi_clk 336>;
> +        interrupts = <GIC_SPI 795 IRQ_TYPE_LEVEL_HIGH>;
> +        phys = <&usb30_phy>, <&mp_phy 2>;
> +        phy-names = "usb2-phy", "usb3-phy";
> +        power-domains = <&scmi_devpd 16>;
> +        resets = <&scmi_reset 336>;

The SCMI clocks, power-domains, and resets do not match the hardware.
FTR, current SCMI implementations do not provide the USBSSPCLK_HSCN_USB
clock :-(

> +    };

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
