Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798461553;
	b=BPZAswRF7teNZkVgiq22fwAnaChLj+lE0J58XR/nu3UtUgfwp/I8FC2J8RtetGo8nD2B
	 FywCh8MVpIMlF2SdHxwxxzSIOe+Jhs+JdupBcQGNbqE4z6gBECmM0n+dX+FoChS8c9/sn
	 0yE2lDN0aF9HULJMjAYJgyHgeNxzPyazJoK23DrZZz7s67e8OMfjR4/f37rUswTAaL0Sb
	 2gUAdRt4cvgx/CKG7khmwAUc8+19wE4txN1gzUh9tjExRTd3AqIBk12eO+i/+Keg7x/xP
	 sgXLIxe2KBtZsUPLmMKv0hi8suV/P+QrgaFd8/BMP9AS7Y0ZKvRkXn9JHaWTh3EMPwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798461553;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=ruaCvGO01M2uFWjFFjFxRa8tJ1581DmG7ce+DnxeohA=;
	b=do3aKwq4M44eqzo/KI4F0yRetLgM6dArT35WO8ZSEXEUj6BHNcL52rJRXQwaYMlyFETg
	 DHTjO/ZZDSG96hsasbWTapsFAeTa4nMvymCQFoYeEfMaiaj6bJGvA6BapxSCe/bVL2Nrl
	 1FJsI4nqsFxcVwKlucNy4VnY1C9St2JFXjrKRi8IXzuwDnRVoZc/iV4hXCcd/bdWOOSP2
	 Vax1BjV1wgvUW7mg65RJEQxqvfWQ7DbnuS+2M2+LWWPZs8FowjTnlMO1ZmgYxOtZuADz4
	 m7HQQyJ+JOCaAE2FPkvwJijRhx3Ibzth0eT3Aukpi4DnHViFIgJ0apfQe9O+5Y8fDWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h5Rt73gZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01685606A68D;
	Mon, 28 Dec 2026 12:39:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h5Rt73gZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC5751F000D9;
	Mon, 28 Dec 2026 12:39:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798461552;
	bh=ruaCvGO01M2uFWjFFjFxRa8tJ1581DmG7ce+DnxeohA=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=h5Rt73gZ3Z/OT8EKvKl8GCLOvof5FiPuCoLvlK/osPJhIAuISSOnWQhKuC2gF1aMX
	 XuXi3xVNsGJ9KV5ran+BCM64BDop0V0bmli8izd/yCcEQto072IT3hGtJwFeJ7vWRu
	 v710lcQ0JJ/vj6cu46FYJVVX4HqrQCS9pRbvNDhhf6N763c1RIu6nDscScj9PphC7n
	 7ziVEFKUjpSvxq50fgYSZ2C6Ejc5LUpD/DsVsvPDPunW7prA0Fvyej8oOblcFkJRN6
	 JMN20NmapWEfTRg2L0YdqULp3Plcvdi37i7837VCOiKY7svdm1VcYhUP4jJdGzhaFI
	 EC9eUOjgH21Ug==
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] dt-bindings: usb: amlogic,meson-g12a-usb-ctrl: Add SC2
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Mayank Raut <msingh2127@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 linux-usb@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261220-sc2-usb-v1-1-e87b05065763@gmail.com>
References: <20261220-sc2-usb-v1-1-e87b05065763@gmail.com>
Date: Mon, 28 Dec 2026 13:39:08 +0100
Message-Id: <179846154873.103090.17724564236925769429.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-20 13:30 +0000, Mayank Raut wrote:
> The USB glue of the Amlogic SC2 (S905X4) SoC has the G12A register
> layout (two USB2 ports, port 1 OTG capable, dwc2 for device mode and
> dwc3 for host mode) and works with the G12A driver data. Add it with
> the G12A compatible as fallback, like S4.
> 
> Signed-off-by: Mayank Raut <msingh2127@gmail.com>

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
