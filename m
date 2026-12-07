Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672656;
	b=Z3qW8Q663r3JGf8v8tJ/AQs4XrsneFk1RcRNUSNpP9F80DriX0omGghSZ1LS4cEIkMo7
	 KsLpDjAGYr7IJ1PSrmjPIWmQNAIvq+u6cUW2upyt/8ob+7omkVCX2OlCEiawSi9jTHwd4
	 qw+YZWD8IIQQ8tGHlVV3vo9pnC/6Uq3uKKLkKJ7/wGqqG7Yw2FWBGeKClnJkMfovSOlyM
	 7PBwkcUiRGgHdcJJE5lr3Gq47FkwpfG0Kol7LcORILH+SLZszcBrJ4b3bWoknDerFYiZc
	 Ld0BGTFVeoJdPxIID4VNtNC70AAxIZ3emHEJehiUkgkzD4i8rPOW9X/jafEcSflrQ0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672656;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=YmZShirDjxd1QhyW5t3HEX9eJIt8tQ4Sepo8KQ0H6DM=;
	b=QMdbcVXPUoqsErSYNIcgxRvFu/LzXG1ylKJ3ZaH2OnSstpMm/SZinADY2Q0K4AehAuwB
	 +u84Rv0YmhO+7GannzzxNB1uGcVy0jXh01pNl/+WU6MqDf0s6B95V6ADSEkhnBFVfPeNY
	 PXvAaM5TzsQ1mr7OYzgGglUzJHVy+igYkkcL0/Nh6edAiHrgxOoQp/RJuoFt3Njhv7B21
	 hHF33PTmWJuQAEYz+YSdQ2TEWMwhfMMCDcu7PtvzjZmVtcL259OOzYjb3Xol/vn7E1w6h
	 Sd+s4tnJ94NsIuApigNum/WxaP+YWW0eBnojkl7HTLtXCqAvRQ5TPneG++ZIiONgyWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=myH3lalH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D010606A31D;
	Mon,  7 Dec 2026 19:44:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=myH3lalH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C4491F0093B;
	Mon,  7 Dec 2026 19:44:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796672656;
	bh=YmZShirDjxd1QhyW5t3HEX9eJIt8tQ4Sepo8KQ0H6DM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=myH3lalHP0o3pzp1JomGgBzncfjyQj1NuxBMVZanRyCDH2fyNphH1q9iBE7pWslKs
	 gOkqWj/Sk/4tHeHap05IJwulLiX08ZNbrekKf60QzGO/K0cXD2fJLxiwnyKQ3cK6zK
	 EZTdcdFpoKf5/aRalmXaqRiPalwhF86fgkDa7bVircyZ/RPwD6tG9+/Ac7nFUzquW0
	 Ce7Jv/qU3fbFfZnaLrijpOguZwXc7kBj3gxxCXlefd8aHy3NsJKP5SpVgxu2mPjd+H
	 weGlav78rRCl4OddbAhOTtyug2hP/F/X4wyZ4IPrRzUsxQlgIpF8C/mXOUajFSz98z
	 eNETw9OnU8mgA==
Date: Mon, 7 Dec 2026 13:44:14 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Ajit Singh <blfizzyy@gmail.com>
Cc: heikki.krogerus@linux.intel.com, devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, romain.gantois@bootlin.com,
	gregkh@linuxfoundation.org
Subject: Re: [PATCH v3 1/2] dt-bindings: usb: ti,tusb1046: Document no-hpd
Message-ID: <179667265397.2952426.8398355017725386628.robh@kernel.org>
References: <20261127132449.89081-1-blfizzyy@gmail.com>
 <20261127132449.89081-2-blfizzyy@gmail.com>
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
In-Reply-To: <20261127132449.89081-2-blfizzyy@gmail.com>


On Fri, 27 Nov 2026 18:54:48 +0530, Ajit Singh wrote:
> Describe boards where the TUSB1046 HPD_IN pin is not connected to a
> usable HPD signal.
> 
> Signed-off-by: Ajit Singh <blfizzyy@gmail.com>
> ---
>  Documentation/devicetree/bindings/usb/ti,tusb1046.yaml | 5 +++++
>  1 file changed, 5 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

