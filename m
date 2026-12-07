Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675096;
	b=VmAuegSSwizYWgeBuHyfCZdq9zcFyuBp242pJyJEqwiSMP+dIwrfNhNX8geMaT7WGRYd
	 SjMAmIu1wP3AdHK7pDq2FrqDGGDDacc4Z7oG1aBCJ6kRaV4M3fXsgYa4X73UzmCn1PS5m
	 DHtAHhpNmcAVMXSQ0nO6YINgEutcitZOTe1VkPMkDaogUrdffoc/28Wec210qZUQV/SCg
	 zyzrtSl9KNzjDqnF8/SviESK4+tNg5mG4BqEuMjnMB/cS+GWPykwAl8/ZsAj2rS60oE/h
	 OFQnIdjSAqYV6TxWI2P8y+zTB8lvi3pll5ZT1jzgp8e3y/u0/et5gzyn3cCKBCJJcmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675096;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=E1mP7QpbSr1h8HATo9O2o1VObb6VL5x/IeWj1I4AGGo=;
	b=U/ckJqIBDjt33ps75jGcpc1EE71uNR62ci4zW9NC63+IexbJG+Xyj8q7tm3TwvheUILu
	 CF+PdTdW7bg5903J+NttQh2H7NGNT2XDF2qiLth7xusDUTmFmllSTOyXp1acTRxR3dmZu
	 ZqTj05E8t2p6Ncw9jyb6umh77XmLNs4/xrHmC3UZ3CGRVjbF0Y3wP1ViGjq2Kg3ZrpgBy
	 aV53Aj9FuFXdHEsxsdNHChHrD3xY/DpJv3nxqjnn2lBl40OQzraHfMLJZERgzgSThrHAK
	 JwqcEI0LlC8V3+bA1q+glK7WudmM7Ax+z0s67QrFryo0rryYLlzT2QzDEb/4wmKMM3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HKOtb1Ge;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D773B606A338;
	Mon,  7 Dec 2026 20:24:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HKOtb1Ge
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F6C61F00936;
	Mon,  7 Dec 2026 20:24:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796675096;
	bh=E1mP7QpbSr1h8HATo9O2o1VObb6VL5x/IeWj1I4AGGo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HKOtb1Ge3ANP86pp+VYi43l49oim4J0JTuSyXzZC1nBB8q0zZB6mVnO5hRzrqagxo
	 R/LHWAhg+oumQ1uNFMAfbNSkEmVkbiNgDQdr/g07iBHqDlGnyXb7PDulqprDJEUxau
	 tyVZO0kzpFSUtnrCaJ7qm1kHhqcTJhpRNdgVo7SxMS8YoatTY0LZRBth7AhaiBP27d
	 prQ8BI7pIVlrnlBWWZkQJ8IrQzkx4xHE8kdAjMwCiITLmz9Zni8aMv+U2lwdRLFIhr
	 jV0dzJWCxNSnADf/SyC+j/qojv7QWODqd9wJk04MT7L7Ck23mpa8NjBjxtQFECKUQG
	 k6NjZ8Mn5XF4A==
Date: Mon, 7 Dec 2026 14:24:54 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Lucas Tanure <tanure@linux.com>
Cc: Vinod Koul <vkoul@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Manivannan Sadhasivam <mani@kernel.org>, linux-usb@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Kevin Hilman <khilman@baylibre.com>,
	linux-amlogic@lists.infradead.org, linux-phy@lists.infradead.org,
	Jerome Brunet <jbrunet@baylibre.com>, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Conor Dooley <conor+dt@kernel.org>, linux-kernel@vger.kernel.org,
	Mathias Nyman <mathias.nyman@intel.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH 3/9] dt-bindings: usb: add the Amlogic T7 USB controller
Message-ID: <179667507164.3265565.12100956247578945480.robh@kernel.org>
References: <20261129092810.146043-1-tanure@linux.com>
 <20261129092810.146043-4-tanure@linux.com>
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
In-Reply-To: <20261129092810.146043-4-tanure@linux.com>


On Sun, 29 Nov 2026 09:28:04 +0000, Lucas Tanure wrote:
> The Amlogic T7 has two USB controllers that are not described. Each one
> can be a USB host or a USB device. In the host role it is an xHCI that
> cannot use addresses above 4GB, although it reports that it can. The
> driver must know this, so the controller needs its own compatible.
> 
> The binding allows both roles, so that device mode can be added later
> without changing existing device trees.
> 
> Signed-off-by: Lucas Tanure <tanure@linux.com>
> ---
>  .../bindings/usb/amlogic,t7-usb.yaml          | 78 +++++++++++++++++++
>  1 file changed, 78 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

But fix the sashiko comment.
