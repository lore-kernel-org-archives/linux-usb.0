Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914721;
	b=kawedS6tIID0/+QQaBid0aVHyG1eUVNGUEG0J2hyGuaPuU+MqEi0tNiavjgjn/ZheXrN
	 S/nsMEcUcVtml1aJIcLRCZyWaTJNSnjigxGOqHYMLtrHMK3/WRDXwwy6SaM/EKWVwmYO6
	 ppCLevg2Rs9Y7jKUBVSC+srIRJS9h/gYsclf3qDj/l31amyDJzdqI6IuXybMes83BtfUq
	 NTVLiwU8qVYWyDLMwCmDMzVNxQnU9ERrZvyFo+vEt/GEZ7dt14jaWGLsg5RjK+p9UKaLE
	 OT69FvQ/hbnj576RGX+G1mPWWkBmllwq+/xVurTwi8GFN9vXfcWgNQ0t5WJD0p3Bhdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914721;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3M8aEDKq8cBRO8HG1FYkXduXWkpMQw6Vb8anVVSWS0I=;
	b=WHzCJPP/1/mv0fZz7xB9Tqm0a9umJuVc4gou5bDayfTANtzQtITFFLqP2jjbkTtVaklQ
	 6T7JOXiKaZhIIhn6XueTlF5eVlF8lZGjCH17clmYUGHAqayFqnBEvO/BL7SO/GJyX1vE7
	 DQilRaG5cj70pS/XeRsT5LXs5TLz/qJ4m0HeJnn+C0Wbz2nZlai69A7w3G5wy/D/OgqkO
	 Gw7TJNOYgdcDWYRL+CjYkPz80rHKTGA7YfowjxIFdDGH8Fmt3ewdGYNrkaAyzETumaOXo
	 DXvRsLuNJzteCC3HY1hv80WKGimFvws1s2zrkBIKTXPz4rQo0Ce7jpTQ7lzD0/QKojA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k5z5Cqby;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76073606A6B9;
	Thu, 10 Dec 2026 14:58:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k5z5Cqby
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95A5A1F00A06;
	Thu, 10 Dec 2026 14:58:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796914721;
	bh=3M8aEDKq8cBRO8HG1FYkXduXWkpMQw6Vb8anVVSWS0I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=k5z5Cqby1NilNELBX78Gt6jSdL9m71VJCoSblBdsFO4dkbxoIV2p3QSWcWyJRTdN4
	 V0tH4mlfLrZN12XWJbmY+KLJrCVBDNW8J6d7tUpYcEqzsuHtjKlxIP5jm448ZTajjT
	 gnhcGwFKR8zLttiKaO3zl9Lq39dGSjsq+gnSzq4doM2w/K8ijz/oGq78zh1haI00d/
	 KyWdSleYiI33pm6o6LIEYGb58FNSif/o3NZ+6Jr7WWCuyBOWwHcBXs3CA00OdzdsPK
	 yMVBdLibZTedH4xxX85nlQjJBadbvjM/XtxOt7s1E+Tf0DMcj/LD3bo4Uqu9HBhqw/
	 s7aa6Fd5w1Ciw==
Message-ID: <sashiko-outbox-261374@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] dt-bindings: usb: microchip,usb5744: Allow
 post-init-providers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michal Simek" <michal.simek@amd.com>
Cc: =?utf-8?b?b3BlbiBsaXN0Ok9QRU4gRklSTVdBUkUgQU5EIEZMQVRURU5FRCBERVZJ?=
 =?utf-8?b?Q0UgVFJFRSBCSU5ESU5HUw==?= <devicetree@vger.kernel.org>,
 =?utf-8?b?b3BlbiBsaXN0OlVTQiBTVUJTWVNURU0=?= <linux-usb@vger.kernel.org>, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <b109ae63f0213842b299cf29bbbb56757c6a5aa4.1796913299.git.michal.simek@amd.com>
References: <cover.1796913299.git.michal.simek@amd.com>
 <b109ae63f0213842b299cf29bbbb56757c6a5aa4.1796913299.git.michal.simek@amd.com>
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
Date: Thu, 10 Dec 2026 14:58:38 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: usb: microchip,usb5744: misuse of
  post-init-providers for reset
- [Low] dt-bindings: usb: microchip,usb5744: post-init-providers allowed
  on I2C node
--

commit ae1d58a4d2bbd715986601e3fb8ffa39438be569
Author: Michal Simek <michal.simek@amd.com>

dt-bindings: usb: microchip,usb5744: Allow post-init-providers

This commit adds the post-init-providers property to the Microchip
USB5744 DT binding schema and shows it on the USB 3.0 peer hub node in
the example.

> diff --git a/Documentation/devicetree/bindings/usb/microchip,usb5744.yaml=
 b/Documentation/devicetree/bindings/usb/microchip,usb5744.yaml
> index c68c04da33998..f35aee2264dc8 100644
> --- a/Documentation/devicetree/bindings/usb/microchip,usb5744.yaml
> +++ b/Documentation/devicetree/bindings/usb/microchip,usb5744.yaml
> @@ -52,6 +52,8 @@ properties:
>      description:
>        phandle of an usb hub connected via i2c bus.
> =20
> +  post-init-providers: true
> +
>  required:
>    - compatible
>    - reg

[Severity: Low]
Should post-init-providers also be set to false in the allOf block for
microchip,usb5744?

Every other USB-hub-only property (reset-gpios, vdd-supply,
vdd2-supply, peer-hub, i2c-bus) is disallowed there because the I2C
node cannot reference any providers.  Leaving post-init-providers
allowed weakens dtbs_check validation for that compatible.

> @@ -106,5 +108,6 @@ examples:
>              peer-hub =3D <&hub_2_0>;
>              i2c-bus =3D <&hub>;
>              reset-gpios =3D <&gpio 3 GPIO_ACTIVE_LOW>;
> +            post-init-providers =3D <&gpio>;
>          };
>      };

[Severity: Medium]
Is post-init-providers appropriate for the GRST# reset GPIO, and what
happens if a board puts it on the peer hub that Linux instantiates?

post-init-providers is for breaking dependency cycles with suppliers
only needed after init, whereas GRST# is a mandatory pre-init reset
with no hardware cycle.  The dangling fwnode link exists only because
onboard_dev_create_pdevs() instantiates just one of the two peer nodes.

__fw_devlink_link_to_consumers() then propagates that uninstantiated
peer's link onto the parent USB controller.  Handling uninstantiated
peer links belongs in kernel code rather than encoding a Linux
workaround in the DT binding.

Also, onboard_dev_create_pdevs() ignores post-init-providers and always
instantiates the lowest-numbered port peer on the primary HCD.  If a DTS
puts post-init-providers on that peer, fw_devlink_create_devlink() sees
FWLINK_FLAG_IGNORE and skips creating the device link to the GPIO.

Because gpiolib does not create its own device link, the active
onboard-usb-dev device then loses probe, suspend/resume
(onboard_dev_suspend() / onboard_dev_resume()), and unbind ordering
against the GPIO controller while the other peer's link still dangles.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796913299.gi=
t.michal.simek@amd.com?part=3D1
