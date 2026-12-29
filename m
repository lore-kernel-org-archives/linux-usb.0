Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798515725;
	b=cIAjQWGDYnc9VMTC+Rtta/S39iAj3FTWf3eUH/+NLGe7b1ErPYqMfRoSt3N9IYVPpV49
	 zj94WN+HUV2hnmgRvdUgZSer1W0vD8x4Py7dbbm2MYoBgJ52zIU90ByfWtvAX8hmzm2OK
	 6SmrYEr2Wt1daygoW0R4A48pvo8dhq0bHntjIUjnubZFXNCPt4sP451hKuRwSi37W9j85
	 uJ5XqfuJwIddKo/lR/SP04kcfui60cGLow/2/KZH+HTe83qfeRWMuTNQHK7y4Mzr3zN89
	 UkhyIEtBzpjGq+Ndh90vv1I+PQfE4+4kc9JYZGToZCLrSPJSkc7ZEAWurdsAPfQpPFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798515725;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hdFyvJAU7RbuJZ2kx1jUCT1zSjCXL9Z9TBxg9Y/uQ8A=;
	b=Mu7COGOtMiDYfcqz8CO1ZfQq7xd30VkapmSbk0Z6Yeh/SjxgHKJqHwP4v4y/MP9EFUYJ
	 oYGH/61E9Kd0ros8gpqyH3K3rOcQ5gG2I16L8vaOjaUyq1XEh5sJgVfmai1Nc0AwDGm1n
	 FheYVVtMAZLNJXY3fA71xjyTXq1yqNHcLJBDTeE9qWCwkYDd4DWY/qcVjD66yeP59Pcx4
	 PaiyajvzIGJKBhG1T83qsTVOh3ArBa4Gk/Co002fRNvMV24IJsfrm8AW+IPGjf5WTkCzj
	 HnKQNTyYs3SyHw6ZShO1i2JH7k/rY47igkGSAvzkqasTslpNQN+UeZ0SdtZe0vFVwVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G0ozIccq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1737B606A31F;
	Tue, 29 Dec 2026 03:42:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G0ozIccq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13E7F1F000DD;
	Tue, 29 Dec 2026 03:42:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798515724;
	bh=hdFyvJAU7RbuJZ2kx1jUCT1zSjCXL9Z9TBxg9Y/uQ8A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=G0ozIccqMsTe04246Nv+3orzU0xFP6/FzFiOJCnAuTf8MshnSc7pd9V67bVcH+KLl
	 tNFplzYxbxJ77XHtKq4okDxH/COmQNWQxCLC/cSX6Q7lDbFbD6RMVxHcbcLIpBFflQ
	 ULmZteRsFgiLTIjoXrmEZRXGYEDEeyxWeQGWV+0QPTxbvyCNJx0mNJ1ypA+R5KNiTJ
	 5r0CcDMSiGAhQ2G3LZrTXRy/tgGju9VlTg6eFncMuiOTrYQs5LgWDXODaT/EMT3uDW
	 iTFZBqWYcN+HrWOpW444AThkc6x6Yml8VkbjsZ+yYlR3IAJ23fq9NYMG8pGsStSkHY
	 Nv/oGygyZKesw==
Message-ID: <sashiko-outbox-291131@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v19 1/3] dt-bindings: usb: add USB HS connector mux
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qianhui Xu" <xiaqinghuan@mail.ustc.edu.cn>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261229032908.1239380-2-xiaqinghuan@mail.ustc.edu.cn>
References: <20261229032908.1239380-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261229032908.1239380-2-xiaqinghuan@mail.ustc.edu.cn>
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
Date: Tue, 29 Dec 2026 03:42:03 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] dt-bindings: usb: usb-hs-mux ports regex permits unbounded extra
  ports
- [Low] dt-bindings: usb: usb-hs-mux leaves usb-role-switch untyped
- [Low] dt-bindings: usb: unresolved generic usb-hs-mux scope and driver
  prose
--

commit 0fa6cc6732d546550e25d098a0d3b419d17beaae
Author: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>

dt-bindings: usb: add USB HS connector mux

This commit adds a Devicetree binding schema and MAINTAINERS entry for a
USB High Speed connector multiplexer that routes a USB controller's
D+/D- pair to one of two connectors.

> diff --git a/Documentation/devicetree/bindings/usb/usb-hs-mux.yaml b/Docu=
mentation/devicetree/bindings/usb/usb-hs-mux.yaml
> new file mode 100644
> index 0000000000000..76af323716bbb
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/usb/usb-hs-mux.yaml
> @@ -0,0 +1,141 @@

[ ... ]

> +description:
> +  A multiplexer that selects which of two USB connectors is connected to=
 the
> +  shared High Speed D+/D- pair of one USB controller.  It sits in the mi=
ddle of
> +  the OF graph link that exists between the controller and a connector w=
hen no
> +  multiplexer is present, so the controller and connector nodes keep the=
ir
> +  usual shape.  The driver exposes one USB role switch per connector and
> +  forwards the selected role to the controller's role switch.
> +
> +properties:
> +  compatible:
> +    const: usb-hs-mux

[Severity: Low]
As reported by Rob Herring on v18 [1], what specific hardware does this
generic usb-hs-mux binding describe that is not part of another device
and has no power supplies?

Unlike Documentation/devicetree/bindings/usb/gpio-sbu-mux.yaml, this
schema keeps compatible restricted to usb-hs-mux without specific switch
IC compatibles, power-supply properties, or guidance on whether supplies
belong on the mux-controls provider.

The description also refers to Linux driver behavior ("The driver
exposes..."), which goes against
Documentation/devicetree/bindings/writing-bindings.rst.

[ ... ]

> +  usb-role-switch:
> +    $ref: /schemas/usb/usb-drd.yaml#/properties/usb-role-switch
> +    description:
> +      The multiplexer assigns the USB data role of each of its connector=
s,
> +      one role switch per connector port.  A connector finds its own role
> +      switch through the graph link to the port it is wired to.

[Severity: Low]
Does this leave usb-role-switch untyped?  The referenced subschema in
Documentation/devicetree/bindings/usb/usb-drd.yaml only provides a
description and omits type: boolean, so non-boolean values such as
integers or strings will pass dt_binding_check on usb-hs-mux nodes.

Adding type: boolean to usb-drd.yaml or locally here would enforce that
usb-role-switch is a boolean flag.

> +
> +  ports:
> +    $ref: /schemas/graph.yaml#/properties/ports
> +    description:
> +      Three ports.  The two connector ports carry the multiplexer state =
that
> +      selects them in their reg value; the last port connects to the USB
> +      controller.
> +
> +    patternProperties:
> +      '^port@[0-9a-f]+$':
> +        $ref: /schemas/graph.yaml#/properties/port
> +        required:
> +          - endpoint
> +
> +    required:
> +      - port@0
> +      - port@1
> +      - port@2

[Severity: Low]
Should ports declare explicit port@0, port@1, and port@2 properties
instead of using '^port@[0-9a-f]+$'?  That unbounded regex allows
invalid nodes with port@3 or higher to pass dt_binding_check even though
the binding fixes the mux to two connectors and one controller.

Explicit port properties with per-port descriptions would also reject
extra ports and avoid restating the port count in the ports description.

[1] https://lore.kernel.org/r/20261228160900.GA437253-robh@kernel.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229032908.1239=
380-1-xiaqinghuan@mail.ustc.edu.cn?part=3D1
