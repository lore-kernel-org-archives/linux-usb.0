Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934748;
	b=b4zF1FcTdG3FpArWTq00GVSgF9opWVZTTOreLQyN0KiljUrTzWGfMKrrBwi86FXAQ7TT
	 udWsxXKMszLctpZu5DBLTqFrIoMDtKLZAnJc9Ml2azuRvX35iMog946e5ODUD1F4K7FOz
	 tY72w9HSTnA2b5sSK8qiX51XsgfojTV+AzQgYDVyjzSo1D2BGgSGv4E2Gt9jVlJ31K7qp
	 d3YCMJlf7zG+w8HcI+a+S9J7g/YrACvCwZ05oYbHQQhxP0FkBJBh4tLgZYxAE3RYF3TJb
	 z+YX2TQ7agLCjoOEZWm/iUpCyMMkYCuS2MwaO97Dt8+bXHuPsglhzIUdZDujkr+y/zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934748;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KMt6iIejSccd+Vwa8QgoMUHbCLHmPOpIvGyndy2FTQ4=;
	b=ia/DdXpcrEoYoNcgPCDF0RH9m15u90l0R72YK4WPH3gWNwm86Qt5Yir0rHCN1HfbWvfz
	 Td8ccuFm0PogE4sGcskLNRjhcvQbEKrbcfndSig6xIZwED3bpaWvCHVm+BcW/BnRbdoPz
	 Uz3EyBHi+kwfapUWQcV3lkKPruBdyg/PObDd5cXa/Z73hla+l+52TwVTWfBvBCDR+2zKI
	 ddDD+o3Qukmn+VQkrr1mHCk/1yQdVHesdRxq2r4CZMrc85qfCHv+kiLdr2ail3i/IZRHT
	 S2mIL0U8hWnj9HzTQrCIDbTlYxonSl0AnAR0nFUNdlkdue4pQT+I/hHXxD54HMqzmuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I0VlSSRG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 590D7606A31A;
	Tue, 22 Dec 2026 10:19:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I0VlSSRG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A98371F000D9;
	Tue, 22 Dec 2026 10:19:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797934748;
	bh=KMt6iIejSccd+Vwa8QgoMUHbCLHmPOpIvGyndy2FTQ4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=I0VlSSRGNtvJIW7mNgho/0IM/IdbOnlvq+oNQbxr8nkmumBd3JXZutcIQXJyYDs2v
	 ZytnjPLXKW91Te8lq2e6ZbRTiZRRp0wVHUrkVYkd6AfcDQA0rA4OpikPVluIxHLk7w
	 PBrkk7G8pBu6ILB3PNAjKru7npcn+mjmBuhgdabrVhW212MzgDNPKh1HDI7aEIpN0F
	 obIWYjFFgwQRXVuT+B6o4YB8F8XBFNihha0mZsj/W/gqvUbwOpuhW37DutTsYcVxdk
	 4SKh9PWoEr60vqwvNnFfTJJYY1rJGoAYCeMV35hu+ou9xgQ5LG4ema7WKqyY+37li1
	 wH0+0U+eYG8wg==
Date: Tue, 22 Dec 2026 11:19:06 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Akash Kumar <akash.kumar@oss.qualcomm.com>, 
	Rob Herring <robh@kernel.org>, linux-arm-msm@vger.kernel.org, 
	Wesley Cheng <quic_wcheng@quicinc.com>, linux-usb@vger.kernel.org, Wayne Chang <waynec@nvidia.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: Re: [PATCH 1/2] dt-bindings: usb: cypress,cypd4226: document the
 cypd6239
Message-ID: <20261222-chirpy-narwhal-of-fantasy-89c26b@quoll>
References: <20261214-seca-usb-v1-0-f96855d06256@oss.qualcomm.com>
 <20261214-seca-usb-v1-1-f96855d06256@oss.qualcomm.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261214-seca-usb-v1-1-f96855d06256@oss.qualcomm.com>


On Mon, 14 Dec 2026 16:43:39 +0100, Bartosz Golaszewski wrote:
> The CYPD6239 is a dual-port EZ-PD CCG6_CFP Type-C PD controller found on
> the Seca Ride board. It shares its host interface with the cypd6129 but
> s not documented.
> 
> Add it with the cypd6129 fallback, like the cypd6229.
> 
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/usb/cypress,cypd4226.yaml | 12 +++++++-----
>  1 file changed, 7 insertions(+), 5 deletions(-)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




