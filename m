Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538815;
	b=o3YhAo0JdjgyJff6RJR5GqSR096m4v5EdefGWvR+wS1XBQ+jfEiuXDYaCoNYNFOqsR0O
	 noYMy9dcXUSWI9eKAJsgOaBnZ0dpMOtnUB0W3y8Vzmpb69Taf0b96EL2Xy7lNYYGE+ikc
	 tNXcyPSDYXkO8/aKcPRBP1+oXJJaI8jQ7c9APSf+jCf0Uveig9AmSXuzgo2z/AbUiOg8G
	 GwDNVQ97YYFkM/JwpJ8OwYqPqA/V4x9NIVgv6rKqtlm84gF8fRucCTAvlTHzsyl79SD1X
	 VYTqO1i7paxObpk5hg/gLf5r0ewDK1xcVOEwsXpF7+AL1Usq5C/e1ifDhQeWhldFyCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538815;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=DuSoKBM+HevRhIUOA8kdkZhdmwgAP5VMwndlVXEyJDY=;
	b=3hnEdBJF7QqPHFjVoNLdKxRKTwjp8w7eJjoNPnwWF4lExH6XgQ4hvwKiaBsUc3Jc1X10
	 fAEouKLHwBl2KUOz/3fkxvbnhEgaE7soGaai+0bSb177HD1/YSjA6OWdieR253R6X5gWQ
	 Is0i34JGxc0uQoXOZ5A+lwAqDnLLxPODGb0I7zSoeLekQ3IZtev3Q6yIKDFBDhmxR0AEj
	 I8zGQE3wCpExJyt/0JFRjtrC6nSn866DKxbePXWfcBRf/cL/LPSLOFpnqSWC7kiEmFQpx
	 t+S5D88InmvETiPOtM45HXnjBt8qUW2VrzOJ5FPICoWz34eeupziLa//+G0LkEn6EMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IScGSO7p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AFF6606A32D;
	Thu, 17 Dec 2026 20:20:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IScGSO7p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FA301F000D9;
	Thu, 17 Dec 2026 20:20:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797538814;
	bh=DuSoKBM+HevRhIUOA8kdkZhdmwgAP5VMwndlVXEyJDY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IScGSO7p5N1TS5BU9bQG6oz/HUWNiU7fSn6qb0NEDPVuJM2gfeBbuN3+URhxmE7D8
	 HUn2FS2oq/HH5p+xZilmD/+5vxYQyfNSigBTJd39QBWqhpvKHJDIwBDf+aTskU1WFY
	 E5E/fclJBqwCPPhpW+OQnyJxsiVu34z4zsh/LchM81PC37x5mYasuPcAViWJrCKn13
	 FRRciMOqV7wYU7t9fhzVn1c5LYZvBU2XES5BDTUATtlRgT9Hk6THY6rBjF/ZjuH6Fd
	 0CL1NTloIkxhr01+fl1lKagK8gcEr30XYcWfSDfNmYGDXhEcVnZDsX5OJiJJEarzHi
	 855LaeT0mHAjQ==
Date: Thu, 17 Dec 2026 20:20:10 +0000
From: Conor Dooley <conor@kernel.org>
To: Alexander Stein <alexander.stein@ew.tq-group.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Michal Simek <michal.simek@amd.com>,
	Shyam Pandey <radhey.shyam.pandey@amd.com>,
	Matthias Kaehlcke <mka@chromium.org>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Stefan Eichenberger <stefan.eichenberger@toradex.com>,
	Markus Niebel <Markus.Niebel@ew.tq-group.com>,
	linux-usb@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v3 1/3] dt-bindings: usb: microchip,usb5744: add support
 for USB5734 hub
Message-ID: <20261217-handwrite-unselect-e5335a98b3f9@spud>
References: <20261217075706.3505976-1-alexander.stein@ew.tq-group.com>
 <20261217075706.3505976-2-alexander.stein@ew.tq-group.com>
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
	protocol="application/pgp-signature"; boundary="xDjK/CpgEhbjsHvX"
Content-Disposition: inline
In-Reply-To: <20261217075706.3505976-2-alexander.stein@ew.tq-group.com>

--xDjK/CpgEhbjsHvX
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 08:57:02AM +0100, Alexander Stein wrote:
> From: Markus Niebel <Markus.Niebel@ew.tq-group.com>
>=20
> USB5734 has nearly the same features and interfaces. The main difference
> is special Mode allowing to reverse the direction of the upstream and the
> first downstream port ("Flex Connect"). This feature is accessible at pow=
er
> up time per hardware design or at runtime. Runtime support can be added l=
ater
> if needed.
>=20
> Add the USB5734 as compatible.
>=20
> Signed-off-by: Markus Niebel <Markus.Niebel@ew.tq-group.com>
> Signed-off-by: Alexander Stein <alexander.stein@ew.tq-group.com>

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

> ---
> Changes in v3:
> * Updated description for new USB hub
> * Added the new HUB to the property constraints
>=20
>  .../devicetree/bindings/usb/microchip,usb5744.yaml   | 12 +++++++++---
>  1 file changed, 9 insertions(+), 3 deletions(-)
>=20
> diff --git a/Documentation/devicetree/bindings/usb/microchip,usb5744.yaml=
 b/Documentation/devicetree/bindings/usb/microchip,usb5744.yaml
> index c68c04da33998..37a106e91d41f 100644
> --- a/Documentation/devicetree/bindings/usb/microchip,usb5744.yaml
> +++ b/Documentation/devicetree/bindings/usb/microchip,usb5744.yaml
> @@ -4,7 +4,7 @@
>  $id: http://devicetree.org/schemas/usb/microchip,usb5744.yaml#
>  $schema: http://devicetree.org/meta-schemas/core.yaml#
> =20
> -title: Microchip USB5744 4-port Hub Controller
> +title: Microchip USB5744 / USB5734 4-port Hub Controller
> =20
>  description:
>    Microchip's USB5744 SmartHubTM IC is a 4 port, SuperSpeed (SS)/Hi-Spee=
d (HS),
> @@ -13,7 +13,8 @@ description:
>    (LS) USB signaling, offering complete coverage of all defined USB oper=
ating
>    speeds. The new SuperSpeed hubs operate in parallel with the USB 2.0
>    controller, so 5 Gbps SuperSpeed data transfers are not affected by sl=
ower
> -  USB 2.0 traffic.
> +  USB 2.0 traffic. USB5734 is a similar hub with additional FlexConnect,=
 which
> +  allows switching upstream/downstream direction on port 1.
> =20
>  maintainers:
>    - Michal Simek <michal.simek@amd.com>
> @@ -22,6 +23,9 @@ maintainers:
>  properties:
>    compatible:
>      enum:
> +      - usb424,2734
> +      - usb424,5734
> +      - microchip,usb5734
>        - usb424,2744
>        - usb424,5744
>        - microchip,usb5744
> @@ -61,7 +65,9 @@ allOf:
>        properties:
>          compatible:
>            contains:
> -            const: microchip,usb5744
> +            enum:
> +              - microchip,usb5734
> +              - microchip,usb5744
>      then:
>        properties:
>          reset-gpios: false
> --=20
> 2.55.0
>=20
>=20

--xDjK/CpgEhbjsHvX
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayRD+gAKCRB4tDGHoIJi
0qiZAP9t/exXs5jqyDQhJG4G15Dxkq4mPTaM+Eptsj0poUPb5QEA/iZSMLCxsTtb
n6llqf5hYKyuof7n+wxoQ+xKdxf2OAM=
=uXma
-----END PGP SIGNATURE-----

--xDjK/CpgEhbjsHvX--
