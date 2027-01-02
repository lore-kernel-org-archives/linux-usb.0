Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798882911;
	b=1uK0FejbgZInGppJgrc1n/hHObGMmGGap3WeaS96WiTCtbFKulvyUKOsgmTda1fIaGRe
	 /7CNn4lgVGsCb7l8JYW5tmAIb4+ChBNQQUYowYpaTL+jLSOJCRsHtZWvpZ1MW7SzypXkN
	 fl9Qm4Os7lWwGSxz/C1WTbKzo0UwQvu3gK/qukWTbM/lgGhAGKggMWxi4HnbfeW8I0q+P
	 +Ib76cCpO2RiZz7vT03eJwouajqWmYt19ffn1fcEkDKVRG6eLcCtI27ZBwb8vLOaXrb99
	 ugQ9IkPrMXwNqxi1znWtzfYusS+J4nTXPERt3LNXrhzKKRCDy0kee6nFKgrQNgKQJag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798882911;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/86H0pdPI3Re6pOrIWyVFTTO3oD+2nbHP9gwoKgwMpI=;
	b=n6DlZSvVQzbJootg8IDOiDRW3kyFGWh2Ha6ncwi6LeWTktjNeKgOGZi5uN7Z0fmEEIsr
	 LWFwUuAqjwWfX3gcRPe5APk3hdZAnmw+rLOXq3q7EXAKClUDuByonaApKFGK8x945Qnh0
	 ZhxHax8hVoO0UcJG0FZ7MIA4mx0w2GV/8oK8D9aCIEMVDR606ANaMflIlkqJgsK2ScG4O
	 MplGIWfhkDr/+xGWCq2t/fnUYnIoU8kKTqbvv+JB8V9XBqqROL9Y0DH12L8IjVsM5Jn3d
	 nU2/+l8dtd0qn3lTtG5ZEGw/pvMxtucWanP75PM/rwx4o3CZTjWVRdnbOJlFaLpMt4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oz1JPLEC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3958D606A31F;
	Sat,  2 Jan 2027 09:41:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oz1JPLEC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A6B61F000CA;
	Sat,  2 Jan 2027 09:41:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798882910;
	bh=/86H0pdPI3Re6pOrIWyVFTTO3oD+2nbHP9gwoKgwMpI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oz1JPLECpP0w8jw+0oOoUT2jUWVmVwkBsJqSGS1xEWpnundY6LR59SU9G5DW+zke5
	 gWB9mhOkBtnuenTO6Am2DoFAS8dXjXzwq6AuvcFugtD2o4vtCTSQBNUpEir4ETd0Ju
	 P2msRmmURtHlIYunG+ypNRSWE/IuGLJsBeESNu/okIsKyhZY3Evbgmn6f4+GTxY+D2
	 2RSSORmCYDzHVcR7g0AC12RLnQzgb0+M7X4BAB6aKhJp+TqCivJ0cYy4hoIz56uilL
	 muSMYeO7IiDmm2POop8WHHcTF1TMVFRgLDRIF0gQo/xyH34rMUwchK0Qrp/IntoXyR
	 br+5peSi6JMZg==
Date: Sat, 2 Jan 2027 10:41:37 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Conor Dooley <conor+dt@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Peter Chen <peter.chen@kernel.org>, linux-usb@vger.kernel.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Xu Yang <xu.yang_2@nxp.com>, Peng Fan <peng.fan@nxp.com>, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, Rob Herring <robh@kernel.org>
Subject: Re: [PATCH v3 2/4] dt-bindings: usb: ci-hdrc-usb2: allow
 required-opps on qcom controllers
Message-ID: <20270102-smilodon-of-nonconcrete-sorcery-1ddc45@quoll>
References: <20261231-msm8974-hsic-chipidea-v3-0-dcf4819fa96f@oss.qualcomm.com>
 <20261231-msm8974-hsic-chipidea-v3-2-dcf4819fa96f@oss.qualcomm.com>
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
In-Reply-To: <20261231-msm8974-hsic-chipidea-v3-2-dcf4819fa96f@oss.qualcomm.com>


On Thu, 31 Dec 2026 16:53:52 +0200, Dmitry Baryshkov wrote:
> The HSIC instances of the Qualcomm chipidea controllers require the
> VDDCX corner at nominal or above while operating (the vendor kernel
> votes the corner from its HSIC host driver). Allow a required-opps
> entry so the corner requirement can be expressed on the power domain.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml | 4 ++++
>  1 file changed, 4 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




