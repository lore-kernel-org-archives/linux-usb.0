Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927624;
	b=KVyA1tDaZI3ROtUHxnnGzK9yj89tMOTUIc+olH5MmAjW1exgt10wolafCBAdcNU+gq5o
	 oIWZAckxP3oU/8HW1TY4bT+t0ch741F0YjdTMKqRonpgeQGOBs+4b8Wo77MW/WfJ5r8QR
	 CT+YnDL6xCZl73B61ix+IjOXo50pQwjvJrTaHo07yn/Np9Tz/Iwo4Ea6ag1cbh0AXLpgP
	 Q6fp7sHnI9XmVAx5DtN/qpQjpqI4andabvHjSoUJbooGlG5MGKQdKfuo80Lcz9Si4YH3E
	 BYlltI7k95dcW98TKpcYp9fbrQwEiKOkgCtdi1wloEjsvQR7iMHh91dHw3c/dcjsxnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927624;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=eZSHbrNlBPRQKCSYTBhXEKqJ5wZ7KL2+e43ORBh+DDA=;
	b=jq7xrifsxe+W7V8bellfpmn8UOe/jwXKp/gDIAgYI6JdAdKULC/3YazcX9VLVIp12PA5
	 58E/2iolHuwpxI+2147R5RxVX4YhvFLmc7bI564D6SHkLbIsw1qdPN1WGz2J5jHp1S297
	 hbVUAQKFlJMRbk8Fq6HdcG5xOaKM7K7+CV+6fBOxvC7gOI//b+xvfC4tssIE3plYdHnYK
	 ae7KbIa+GmBGtGy/Hhlf6rVlK1E36F+fNPS9JDPX4MBoOfD9tmTOQAaH4j1IOhW9V92ix
	 FBbrcu51cetqqoZM4JWXGHI/a5BwfBmMtPPt4+wQxS0hDVISjRLwBBeTtTPcpjK3hbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cp8GlW3G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 314FC606A31A;
	Thu, 10 Dec 2026 18:33:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cp8GlW3G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8DC61F00A04;
	Thu, 10 Dec 2026 18:33:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796927623;
	bh=eZSHbrNlBPRQKCSYTBhXEKqJ5wZ7KL2+e43ORBh+DDA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Cp8GlW3GYQP8wWRST8IhQz0k6Tk/Gni4Gxx78XkVCNBmVfz2U2dbEfJdiiIiW1xG6
	 hFAtML7s+jAtqkzc7+NJ4adHnXEADi9DBgpAKAr6UB/IiJJUQE7eR9PEqESmkZEmNF
	 11lu0UOSwU2CHc1q9i7VWzOQ/fHbzFGHRf3U7JaDqJSS24i01OY8QqaWIkYh7BGJZE
	 TJT6fIog3+uwVvJqc9+lO2+r8IyJ0aLtrpAThprdpWA197R3WSdRID4wY0BXI7VtYL
	 JM+fKGs1MU3n7VsFpX3/HknAF9yJThCtKj6fxdEZOJOWzni+adyeNhPfmsWfTiX9C0
	 xtu4WMDKRkxig==
Date: Thu, 10 Dec 2026 18:33:39 +0000
From: Conor Dooley <conor@kernel.org>
To: alexander.sowarka@linaro.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Kaehlcke <mka@chromium.org>, linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: usb: Add JMicron JMS581 USB storage
 bridge
Message-ID: <20261210-coroner-fondue-62f2f2696914@spud>
References: <20261210-add-jms581-dev-v1-0-26c6d085c2b0@linaro.org>
 <20261210-add-jms581-dev-v1-1-26c6d085c2b0@linaro.org>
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
	protocol="application/pgp-signature"; boundary="qAnQerEuVtGG+ZEm"
Content-Disposition: inline
In-Reply-To: <20261210-add-jms581-dev-v1-1-26c6d085c2b0@linaro.org>

--qAnQerEuVtGG+ZEm
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--qAnQerEuVtGG+ZEm
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxrwgwAKCRB4tDGHoIJi
0nFmAP9QhhNOAKtUGjo5gqvQl26p7Yd9MCs/JDB51wlAYidvVAEAzUz20VwnDN7u
/Q6ngr8patqLQuJMnVig49PTGFtzWQs=
=76kJ
-----END PGP SIGNATURE-----

--qAnQerEuVtGG+ZEm--
