Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798337357;
	b=kchmYSeSGABwkICEWCHd5XjXKaDcDLL9di5f83WOO0bR3ScC6zW4NMJqy30tcNUmx1b+
	 dSiF/oRlQOAO/onW7ebQKNOx5B4uZhs10JL3Y6eXfqdYAh7Sic9w6Iw5vlRkh+tWOMEMe
	 jgHp54enTxFUjO9PyxRQ2Btbkq2McNHjETcIiXmPbD1sokLjvRey4t76cRkEt6OYe/B1M
	 9HOxTOVyfGqM2XSc3bWZ9FbUlg6qk/gPYNcbJMD4Via+yiTF4gfM56ocSbObMzUPYvLXL
	 tfJ+5+aQoM16J0j+Sw7n9pG5wz9ZJwxiXWD2WxD6NB4Wz+QkW7SLHN9zVidTkqHUdxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798337357;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=n4sEo69B9b8tI0VEzKvgfcwZgae1giYecACibL0Pxxo=;
	b=tWr2NSl/nOuEsxeuurrBWQ6quW2sFVYcLlXvqUU/Dy6J7kvgySgMA1FrP9P0GYyhmPH/
	 eRVZLC/fcygm7QDU9MZZmNRe40oNeHT/taogcMwMp508llYss/bUibeqfApmsrxlJpdpy
	 4VlbDGy5azDn4eC1HXeOFDMuIkA/kdHbyxWzjKtPIJFAqLlgQW0DdXETa0NbE666x6qB4
	 6DIOdyGHWe20VJD193DYPXYoMHq7J+sP+D4h2x0//fDzV+EWLMYz8tJtIkJBxc9sOZKsN
	 //SrhjarFOSWXJ/TYeF9Ls+z2MU6rpevIGAoN3y1mk9tfESTjKSs8cjubK8ElJ6HnpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ihp7u21G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54F2E606A31A;
	Sun, 27 Dec 2026 02:09:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ihp7u21G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4B6C1F000D9;
	Sun, 27 Dec 2026 02:09:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798337357;
	bh=n4sEo69B9b8tI0VEzKvgfcwZgae1giYecACibL0Pxxo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ihp7u21G5CVYgw7CT0zMlGrLTxXTdZ9anQ5oTTjrNxUK+n11p31uuQo47Lrw45UHJ
	 NNkj8d3Uc2p6aR0bBnS9JLIgEwfkfdThTB81ImYfhgu1m8fZtaPZyDXfdC1rH9lxfA
	 +XqNlAGB7tyUR8+FgvTBHiM3qle2dqlc1szAbocN1AfVqYPATclQ72nBoB9AmVDl7f
	 Y1RdwrSvlwYsEBx6vPjhZz64OOF2AbeumL2IkKy+P6Xu+qwlb0Czcy4+c5810/GKVa
	 dvTzK72e18pqch7F5INIxY+1cK/DQJM5ib4P8q3qzNWhosZpaRirYzNTa7f2h39TM9
	 trL2Kn8kHYmvw==
Message-ID: <sashiko-outbox-289323@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v18 1/3] dt-bindings: usb: add USB HS connector mux
 binding
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qianhui Xu" <xiaqinghuan@mail.ustc.edu.cn>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261227020050.679134-2-xiaqinghuan@mail.ustc.edu.cn>
References: <20261227020050.679134-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261227020050.679134-2-xiaqinghuan@mail.ustc.edu.cn>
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
Date: Sun, 27 Dec 2026 02:09:16 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] dt-bindings: usb: custom usb-controller phandle instead of OF
  graph port
- [Low] dt-bindings: usb: ports schema omits required port@0 and port@1
- [Low] dt-bindings: usb: custom mux-state endpoint property allows
  duplicate states
- [Low] MAINTAINERS: USB HIGH SPEED CONNECTOR MULTIPLEXER entry out of
  order
- [Low] dt-bindings: usb: commit subject repeats redundant word binding
--

commit dfa1d005b9da0d554472a102e7f0e75ae5dbc362
Author: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>

dt-bindings: usb: add USB HS connector mux binding

This commit adds a Device Tree binding schema for a USB High Speed
connector multiplexer and a corresponding MAINTAINERS entry.

> dt-bindings: usb: add USB HS connector mux binding

[Severity: Low]
The dt-bindings: prefix already indicates this patch adds a binding, so
the trailing "binding" in the subject is redundant (for example,
"dt-bindings: usb: add USB HS connector mux").

> diff --git a/Documentation/devicetree/bindings/usb/usb-hs-mux.yaml b/Docu=
mentation/devicetree/bindings/usb/usb-hs-mux.yaml
> new file mode 100644
> index 0000000000000..8497eaa311adf
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/usb/usb-hs-mux.yaml

[ ... ]

> +  usb-controller:
> +    $ref: /schemas/types.yaml#/definitions/phandle
> +    description:
> +      Phandle to the USB controller whose role switch receives the selec=
ted
> +      role.

[Severity: Medium]
Should the controller-side connection use an OF graph port instead of a
custom usb-controller phandle?

Physically this is a 3-port data switch, and existing USB controller and
mux bindings (such as snps,dwc3-common.yaml and ti,hd3ss3220.yaml) model
both controller and connector links with OF graph ports.

Using a custom phandle also bypasses fw_devlink: of_supplier_bindings[] in
drivers/of/property.c tracks remote-endpoint via parse_remote_endpoint(),
but has no parser for usb-controller, so no supplier/consumer device link
is created for probe or suspend/resume ordering.

> +
> +  ports:
> +    $ref: /schemas/graph.yaml#/properties/ports
> +    description:
> +      The two connector ports, each with one endpoint on the connector s=
ide.
> +
> +    properties:
> +      port@0:

[Severity: Low]
Should ports list port@0 and port@1 as required?

Without a required list under ports, an empty ports node or a node with
only one port passes dt_binding_check and dtbs_check even though this
binding describes a two-connector multiplexer.

[ ... ]

> +            properties:
> +              mux-state:
> +                $ref: /schemas/types.yaml#/definitions/uint32
> +                enum: [0, 1]
> +                description: Multiplexer state selecting this connector.

[Severity: Low]
Could this use port reg values directly (as video-mux.yaml and
i2c-mux-gpmux.yaml do) or the standard mux-states property from
mux-consumer.yaml instead of a custom mux-state endpoint property?

Hardcoding enum: [0, 1] also prevents using a wider mux controller where
the two connectors are wired to other states, and the schema does not
prevent both port@0 and port@1 from specifying the same mux-state value.

[ ... ]

> diff --git a/MAINTAINERS b/MAINTAINERS
> index 3839407e89f7c..5f6195165b69e 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -29152,6 +29152,12 @@ L:	netdev@vger.kernel.org
>  S:	Maintained
>  F:	drivers/net/usb/smsc95xx.*
> =20
> +USB HIGH SPEED CONNECTOR MULTIPLEXER
> +M:	Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
> +L:	linux-usb@vger.kernel.org
> +S:	Maintained
> +F:	Documentation/devicetree/bindings/usb/usb-hs-mux.yaml
> +
>  USB SUBSYSTEM
>  M:	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
>  L:	linux-usb@vger.kernel.org

[Severity: Low]
This entry is out of alphabetical order in MAINTAINERS; it belongs
between USB HID PID DRIVERS and USB INTEL XHCI ROLE MUX DRIVER.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227020050.6791=
34-1-xiaqinghuan@mail.ustc.edu.cn?part=3D1
