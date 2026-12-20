Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797793296;
	b=zZ9ZwdS8AYy6PFhpp85SPUBoVSr1qJpypMWHiSaBah7h2spqa8tW5p+4UBqEnLJ08v2M
	 LSUpS6ig4RgiNwrYvJCfoWJUVcnoKXqR0ZoBjcctZgvuiYNjcMvUhVeQ8aVDWtvgLomHI
	 09OP+yK8oeOhnTs9F2Vs5AKFeNBP3Mf/pdG+ZKEq+J9COKGDFQTNjBNz5kNT8X5nDgqrE
	 Z1k+DcJYELre4ECukgkXtMPM7d7JGB9AS/k3s3RiAGLddqg8puaPulByAwJC2Ns2YNYBi
	 FpYyidL3UflYMeY6bZl1ox/G57M1jo8Tt+FpE9yebHcRyMI1Oxc2mADbUweYCyGfZMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797793296;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rtRzsNzQRnrYyp7b8E4rDxoFHyuEByncSeSa56SC4eU=;
	b=X3yUWPCmvOAjustcaQ+lSOyOciPNS6fXcwDx5nhgwqEOSLhJOAVLIAKqZIUkSSNc4EX8
	 b+jy1P+m7Jb4NW6IVgFwjsK6U8p5Yq3SPJl6pdH75zFT8OohI/xiIJFLrlfhI62BMUsKE
	 LEDP7mY0Ioo02tOVMoO3wgpAGnt3F2WLRpBdYB/b6OBRJbZ+OoMU82AWOZ129U+qjH3Qu
	 gvsfsI8ApKxJhKK/onmSshXZWp1SmeoHpVIMBglg9XKxSbezpuCUoxZWO8gIBcKNDqv0E
	 UQoEup2hhkoTnGaZg1HLvHEXxLoOa7/F2LLpwD2sBePIl8BRh/2AhnWq5JkkPlrdBxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ekmunAIw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F639606A32F;
	Sun, 20 Dec 2026 19:01:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ekmunAIw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54F6C1F000D9;
	Sun, 20 Dec 2026 19:01:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797793296;
	bh=rtRzsNzQRnrYyp7b8E4rDxoFHyuEByncSeSa56SC4eU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ekmunAIwqR6O5ThMGtPnaFHzinJQw9WdZNzcAtp0YpbyT6hR6KjvasWz+LNx314ML
	 gW99x6mb7x1rZfowXg6E+QhAtCFxFoGfRDkWQG6aKA4ToNHNHxeNvu6IuEdl7ZIz6k
	 WRHtS36afId54TGRPN2gJmr8EozwnlRG80HLY5JCoFqDKNXEowzBKEB8hJ/QJXrrgC
	 ek/ex8jisNpB+Q1kVWz54TtpB/Wndsy2yA8BCsMZf384a25hebzHNrysHgJCSnefE1
	 +zi/SLLvYAP4lVoiKx5G4EWBrfdNAlQ5z4l4PA5beDpMls77t3ZuDcXTlzQ/jHEsep
	 nxuFhIplW8Png==
Date: Sun, 20 Dec 2026 20:01:33 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jianfeng Liu <liujianfeng1994@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Conor Dooley <conor+dt@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, lujianhua000@gmail.com, 
	fshao@chromium.org, linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Rob Herring <robh@kernel.org>, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: usb: describe the Xiaomi Elish
 keyboard MCU
Message-ID: <20261220-classic-automatic-grouse-2c6ad4@quoll>
References: <20261217082218.451648-1-liujianfeng1994@gmail.com>
 <20261217082218.451648-2-liujianfeng1994@gmail.com>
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
In-Reply-To: <20261217082218.451648-2-liujianfeng1994@gmail.com>


On Thu, 17 Dec 2026 16:21:56 +0800, Jianfeng Liu wrote:
> The Xiaomi Mi Pad 5 Pro connects its detachable keyboard cover through
> a Nanosic WN8031F MCU hard wired to a USB host port. The MCU firmware
> enumerates as 3206:3ffc.
> 
> Describe its 3.3 V and 1.8 V supplies and optional notification
> interrupt. Use the common pinctrl properties for board pin states.
> 
> Signed-off-by: Jianfeng Liu <liujianfeng1994@gmail.com>
> ---
> 
> Changes in v2:
> - Identify the Nanosic WN8031F MCU.
> - Use common pinctrl properties, order interrupts after reg, and simplify
>   the example.
> 
>  .../usb/xiaomi,elish-keyboard-mcu.yaml        | 55 +++++++++++++++++++
>  1 file changed, 55 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/usb/xiaomi,elish-keyboard-mcu.yaml
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




