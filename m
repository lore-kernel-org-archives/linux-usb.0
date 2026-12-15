Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363570;
	b=dh2jD1gHNu5K2ntkD7JdeQBVPSj2e+rk9C9ABmd2BgJEDqxd3S3zMQv2C6rI+C2TKXKR
	 xbwaY0k1Uo9+x8X4/ZUIvU1EpHybQcjibhDkONBo2DurkwhnRLGbOjQUuUntexcq+Pajx
	 a6B20Kb2G6IOAmJGao+JxLVTEyDcW2tbnlL7V6Mdkgwb6R9bdbElWSyIhAquua3zxODbq
	 /4iY/UzHtE6T7obHWYxGc1Ss7LCTtBPy8wyK5nHt7kc0oioSvVPDXSCVUj9vaG2wt+cLm
	 6oytCpvSVssSc+B5HhySzr5z7uGi6nY0okSSWFP9WWAQ/gnq/2QzudL9t/SiuA4soig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363570;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=HKvq2bFTuU6CSi5ZobOfQhe2nnPzFO5060YthVq2UI8=;
	b=i+qacJnb/MwAJ0QehuZkeYrT/d2oKd1IK7vrx9sY8I0rz587Mmobah8A1Uh1e0LagH7r
	 XAsDR1frmL1y+ZmBl7zluqEPiUtOzuSRjBaTZbXq35pqQ4dbeqprWo3uqW2Z8iQki/rq8
	 21+CQxk5Y1YzuM0lLixp4cKfxgPyFpWe4RSBqWvSKy3Rltu5oPIzjHy89fJwBNUV9B9ST
	 gOeS/i7Uk6HeNHCIr6AGZmgBvzk0zISOFsNJlDVLIxVKslwb+qYlmLecVkeM3UhwxWDEY
	 zt7H/wNWZkRbGMgI/gTZ7ezLnoWevG3PLMlXkpZwU2YD0qgxDkduuYV6x7EAEwa4FUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ie1dgQZ5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1DC7606A31D;
	Tue, 15 Dec 2026 19:39:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ie1dgQZ5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1152B1F00936;
	Tue, 15 Dec 2026 19:39:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797363569;
	bh=HKvq2bFTuU6CSi5ZobOfQhe2nnPzFO5060YthVq2UI8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ie1dgQZ5FiUs/FHHWB30g1EoMfmQdk7XJu/nIfQlFGhTijD7vx/3pSn2SxciK8BL3
	 uXg1cnF65xaw5iVIlEmLDqEqq0I5ARsx7RotTJrqbhFskaIoEvG6FOUoAm1uodurGy
	 XRHxtePgbwQE0L1XI31c5xwOKNPIcaKJqOZda6wPxM9a3WlbjFi5tN9ho6oV/OaudT
	 mlgeGk7ohmDgEt9CqGWVkOKgd1p+3NdOkbIPr37+Zqh2SfC2ejXZOnMNn/5CddnEKM
	 eoQ1bxgGd8V7aJQ07whGuBteh7xExeLA59UDwFqtQvcZfmwLpdDkLsBgIq8J0m0Ti0
	 UAE/4fxnTIo8g==
Date: Tue, 15 Dec 2026 19:39:26 +0000
From: Conor Dooley <conor@kernel.org>
To: Minda Chen <minda.chen@starfivetech.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Rob Herring <robh+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v5 1/4] dt-bindings: usb: starfive,jhb100-dwc3: Add
 adapter register region
Message-ID: <20261215-imprecise-roundworm-f57357422e68@spud>
References: <20261215075916.107206-1-minda.chen@starfivetech.com>
 <20261215075916.107206-2-minda.chen@starfivetech.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="AOlPFRPi8FfYdar5"
Content-Disposition: inline
In-Reply-To: <20261215075916.107206-2-minda.chen@starfivetech.com>

--AOlPFRPi8FfYdar5
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 03:59:13PM +0800, Minda Chen wrote:
> Besides the DRD controllers, the JHB100 BMC SoC has DWC3 device-only
> controllers which are not connected to a USB PHY. Each of them is
> connected through a PHY adapter to a port of an xHCI controller that
> is exported to the server host over PCIe. The adapter has its own
> register region that software has to program.
>=20
> Move "AllOf" properties after "required" and describe the adapter
> register region as an optional second "reg" entry and add "reg-names".
> The DRD controllers keep a single register region.
>=20
> The adapter is only present on the device-only controllers, so
> restrict dr_mode to "peripheral" when the adapter region is described.
>=20
> Signed-off-by: Minda Chen <minda.chen@starfivetech.com>
> ---
>  .../bindings/usb/starfive,jhb100-dwc3.yaml    | 37 ++++++++++++++++---
>  1 file changed, 32 insertions(+), 5 deletions(-)
>=20
> diff --git a/Documentation/devicetree/bindings/usb/starfive,jhb100-dwc3.y=
aml b/Documentation/devicetree/bindings/usb/starfive,jhb100-dwc3.yaml
> index fbabe99e9d5c..f4db0186fb35 100644
> --- a/Documentation/devicetree/bindings/usb/starfive,jhb100-dwc3.yaml
> +++ b/Documentation/devicetree/bindings/usb/starfive,jhb100-dwc3.yaml
> @@ -10,17 +10,26 @@ maintainers:
>    - Minda Chen <minda.chen@starfivetech.com>
> =20
>  description:
> -  The USB DRD controller on JHB100 BMC SoC.
> -
> -allOf:
> -  - $ref: snps,dwc3-common.yaml#
> +  The USB DRD controllers and the USB device-only controllers on the
> +  JHB100 BMC SoC. The device-only controllers are not connected to a USB
> +  PHY. Each one is connected through a PHY adapter to an xHCI port that
> +  is exported to the server host.
> =20
>  properties:
>    compatible:
>      const: starfive,jhb100-dwc3
> =20
>    reg:
> -    maxItems: 1
> +    minItems: 1
> +    items:
> +      - description: DWC3 core registers
> +      - description: DWC3 device controller PHY adapter registers
> +
> +  reg-names:
> +    minItems: 1
> +    items:
> +      - const: core
> +      - const: adapter
> =20
>    interrupts:
>      maxItems: 1
> @@ -47,6 +56,24 @@ required:
>    - clock-names
>    - interrupts
> =20
> +allOf:
> +  - $ref: snps,dwc3-common.yaml#
> +  - if:
> +      required:
> +        - reg-names
> +      properties:
> +        reg-names:
> +          contains:
> +            const: adapter
> +    then:
> +      properties:

> +        reg:
> +          minItems: 2
> +        reg-names:
> +          minItems: 2

Isn't this redundant because to get here you must have two entries since
adapter has to be the second?

Cheers,
Conor.

> +        dr_mode:
> +          const: peripheral
> +
>  unevaluatedProperties: false
> =20
>  examples:
> --=20
> 2.17.1
>=20

--AOlPFRPi8FfYdar5
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayGXbQAKCRB4tDGHoIJi
0r25AQCqMb49fw2XagBms3LFE8246ITAQ9SqyZY6AUqVgw5zyAD/XHuATNHqWs/m
4wtPFTFE3PwQtkkUfEP7ky3Sks9Gcw8=
=ybsn
-----END PGP SIGNATURE-----

--AOlPFRPi8FfYdar5--
