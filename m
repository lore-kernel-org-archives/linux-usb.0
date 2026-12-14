Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274878;
	b=YDNiVRcoePy9AzzjiYhH0EYaGKdsCCrKEp0OVXS2gIrSOgnEJDWtYJVj9j/I1ueAjU3U
	 lKXMZFa5ilikZ2KjALtsBm1B1yN5bnnWOzKtKTgZv8ofTxbZKlogWZWzPzWa0mhiEFPVF
	 c4n5ec14Ra+BmCRd9Qp1ouocryJ5Cr6tGCY2yT4UmCDuwTffs83AdYdlH4GOX1jMQg530
	 6hTsQHPcN/XfCSz8ZYxQg80ppiV+BK03b/05CwCcps19n7OoUqqOUBXRWnFHoMR/VSMq3
	 altC2JWDJnda+3suyhrN0t51qzf3oaWyUmBcb9ds7JMC+l13wkLyw6dUCxRHzEcEH+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274878;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Kt9TanRE511E4LrgPeXNAjStcyLm5swKH3u8EJVP8pA=;
	b=V7dgwm9ZhqoWw8F+RxtnmR5daaIH1SK4fjawc5emcLHt8FzVC4Uqdjlp7IMAMN9lQ4wD
	 7isAwN6jwqfGSgbKW6ifsCTAsNoQCvxFmxF44GOxFIzob8rtQFkjLVMJogPCc+YwSU11L
	 z1DBiHCGvLRIEWN4k1aBr9m/seF8qmmwytGaLR2OtgNdhKII83Ovn+wNvUNuSAKVe3emK
	 nP17CuVUUTUPWhwOMUt5MuCTAZgMRCzzRRIq8dLApyv+o0ayPEquZx9xOHZhABpN69L0v
	 vry7Q15rug/qRgmXicqmJSj0iCWDYh1bDkH77DSSQJqOhnzqGRUYcUS8dc51Ya9C/9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E4ssHG86;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C79C1606A31F;
	Mon, 14 Dec 2026 19:01:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E4ssHG86
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 550EF1F01564;
	Mon, 14 Dec 2026 19:01:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797274878;
	bh=Kt9TanRE511E4LrgPeXNAjStcyLm5swKH3u8EJVP8pA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=E4ssHG86AR/RG9O9RVc315mrwyh/LlW/vDpTA9DPu9UzC3n6uaw2FUjIkiRGjWExS
	 uwe0RuqdILhIbo8U3XacSf97GRSomj2zN+GhUfilC53ZqIRH4VOHimhuu79GwOS9HO
	 wZQPaoOfWn72XwHoe4qIa80E+mHQNzPHsuvCxkojx26UzBZl/qX/B7vp+eLzyOozJk
	 PNFRJNJD535v1NfA0yaHQ0MqxPHfSzzE/RaUBH7tr47/1N5NLS3xdDcvrxC7ro0vKl
	 j4rNSNunOjUjrCZPlJmy8cfIqx5ew/1DM0RZp799sxh+QEy5hidpWBXrlFfg+pL4xE
	 81kgg9pHrSxNw==
Date: Mon, 14 Dec 2026 13:01:15 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Marek Vasut <marex@nabladev.com>
Cc: Alexandre Torgue <alexandre.torgue@foss.st.com>,
	linux-usb@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	devicetree@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	Conor Dooley <conor+dt@kernel.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] dt-bindings: usb: generic-ehci: Restrict
 access-controllers to ST STM32MP2 SoC
Message-ID: <179727487308.1530878.7163642011410771107.robh@kernel.org>
References: <20261212180757.160633-1-marex@nabladev.com>
 <20261212180757.160633-2-marex@nabladev.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212180757.160633-2-marex@nabladev.com>


On Sat, 12 Dec 2026 19:07:40 +0100, Marek Vasut wrote:
> Tighten the access-controllers DT property availability, restrict it
> only to ST STM32MP2 SoC, which is currently the only known user of it.
> Once more users start using access-controllers, the restriction can be
> losened here.
> 
> Signed-off-by: Marek Vasut <marex@nabladev.com>
> ---
> Cc: Alexandre Torgue <alexandre.torgue@foss.st.com>
> Cc: Conor Dooley <conor+dt@kernel.org>
> Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
> Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>
> Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>
> Cc: Rob Herring <robh@kernel.org>
> Cc: devicetree@vger.kernel.org
> Cc: linux-arm-kernel@lists.infradead.org
> Cc: linux-kernel@vger.kernel.org
> Cc: linux-stm32@st-md-mailman.stormreply.com
> Cc: linux-usb@vger.kernel.org
> ---
> V2: Rebase on next-20261211
> ---
>  Documentation/devicetree/bindings/usb/generic-ehci.yaml | 3 +++
>  1 file changed, 3 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

