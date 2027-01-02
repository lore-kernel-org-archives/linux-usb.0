Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798900028;
	b=2k8+NnqEMnnO17i6Scd60vEwBXuIr+dQGrNmwKMogslfvmVkoxkAs4R25ICbK0ammQgm
	 khJf32csIprP05edDww2TOkWp0ulKMjzJXO/GATbhnYstLYGSVTAoPispyMr2UImyX3Xh
	 CAbRSJD/O0BpwWkZIgEaOx4nxrbCZmpJ1sTS27lS8s1dJHA2QTYq1aR1bE0g7uGuIL64A
	 i7Q9PXG+oaQuWe96kV7T4rwaohF3sraNvSdTtw6W+yNObz7+/VX8LXROg/HDcGHfK27SZ
	 rL9VWI6btIYL03ss8W5L+9aEPjtlL6BuQlIWOB2sD2CjuqrzdF9of3Tp+ObW0a8BNzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798900028;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5AptuVmWWb0gVRsTO/Z3WkzJ0B2eBJXv0yBm11jycpA=;
	b=PdYmTbKnhYNjuf0y5fWuLsJ82x4iMtwfnaiSDqk5urNWoFLk0gfrY+bN4TugUYpw7lXL
	 3kgCeR4+6id+lc/NJO951qsCBID53vaROlPXZdflajQ2YLnE0HvhUkk/ystgafCYNIP2N
	 hLK7IMgctk5fHjcViR4BCiRppXxxK1wSZtv3TOTfPOKp0vPO7Xhfo/WCRL34FWVKT5P9b
	 SZJG+4U5Kjbe+oVP8uFG3nXGlQfQ7MnDGE8+xy5kAErShDo5p5LZ+3lAFwGZ0QZDlUXBE
	 O/+hd0IVitdg0+04N7PIEhzb33yvo8u0G2J88OpBffYI9DGTQ5e+Pw/KTIwI7QYXMPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="e8G/UCqq";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4BCC606A31F;
	Sat,  2 Jan 2027 14:27:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e8G/UCqq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F7A11F000CA;
	Sat,  2 Jan 2027 14:27:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798900028;
	bh=5AptuVmWWb0gVRsTO/Z3WkzJ0B2eBJXv0yBm11jycpA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=e8G/UCqq2DIH5aQfBhY32OjVdQ91SE9m+oTXcetQmcaz6CsirTDsTzoB8cAs8FPAW
	 4GoVfvndXCHdoCOEvoLFkD+jh2k+b+r2Td+N6Q+9CfNIhbiC/9dZepcaggPQGXTlQw
	 MkUelwgvsLG0LwD2CMcfXw6FFKd1FmV3YYdWnN7AVdED1X7eftcnxzPzBzNp8cqGfG
	 jqQ92CnCGXZpLslZ/b9cWAMpBYtUb5ErmNBYNqEurW3XbdYRS49ALVwnaNzsS9In03
	 xlwTMYMrtwavuYPwStSBuGwVW7T6Wtj6ObxqCfU4q1pVm6nbx9AvxkafIN2XRZTQwV
	 t5cDU24OU+36Q==
Message-ID: <sashiko-outbox-295529@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 1/4] regulator: dt-bindings: Add Silergy SY6862C
Reply-To: sashiko-reviews@lists.linux.dev
To: "Utsav Balar" <utsavbalar1231@gmail.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20270102141828.dd96a72d4a7d7316@lapis-mainline>
References: <20270102141828.7594e14f3b2b21b3@lapis-mainline>
 <20270102141828.dd96a72d4a7d7316@lapis-mainline>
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
Date: Sat, 02 Jan 2027 14:27:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] regulator: dt-bindings: asymmetric top-level and child
  regulator ABI
--

commit bf9c0d720f9f93670e1926443e4aad1db13a5e18
Author: Utsav Balar <utsavbalar1231@gmail.com>

regulator: dt-bindings: Add Silergy SY6862C

This commit adds the Devicetree binding schema and MAINTAINERS entry for
the Silergy SY6862C USB Type-C power path switch.

> diff --git a/Documentation/devicetree/bindings/regulator/silergy,sy6862c.=
yaml b/Documentation/devicetree/bindings/regulator/silergy,sy6862c.yaml
> new file mode 100644
> index 0000000000000..d2b3e157c62fb
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/regulator/silergy,sy6862c.yaml
> @@ -0,0 +1,85 @@

[ ... ]

> +allOf:
> +  - $ref: regulator.yaml#
> +
> +properties:
> +  compatible:
> +    const: silergy,sy6862c
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    maxItems: 1
> +    description: ALERT output, asserted low on any latched fault.
> +
> +  enable-gpios:
> +    maxItems: 1
> +    description: EN input, on boards that do not tie it high.
> +
> +  vin-supply:
> +    description: Supply on the V5V pin.
> +
> +  vchg:
> +    type: object
> +    $ref: regulator.yaml#
> +    unevaluatedProperties: false

[Severity: Medium]
Should both power paths be modeled as peer child nodes instead of applying
regulator.yaml# to the top-level I2C device node while nesting vchg
underneath it?

Mixing regulator.yaml# on the parent node with a child vchg node conflates
chip-wide pins (enable-gpios, interrupts) with V5V regulator properties and
implies a parent-child hierarchy between two mutually exclusive peer paths,
even though enable-gpios on a regulator node normally controls only one rai=
l.

Applying regulator.yaml# with unevaluatedProperties: false at the top level
also inherits its .*-supply$ pattern, so misspelled *-supply properties on
the chip node pass dt_binding_check silently.  In addition,
regulator_of_get_init_node() expects peer child nodes for of_match lookup.

Representing both paths as peer child nodes (such as v5v and vchg, as in
qcom,pm8150l-lcdb.yaml) with additionalProperties: false on the top-level
node keeps chip-wide resources separate and matches existing dual-output
regulator bindings.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102141828.7594=
e14f3b2b21b3@lapis-mainline?part=3D1
