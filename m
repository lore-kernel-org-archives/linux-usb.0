Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492421;
	b=G9txxsqt453Uz2vJDBbRjd1qemMBPyx3WXTfvpqacjYFAEYz6bY/IPLghr78AruCU6qC
	 0P60EIHLGpfEe/sUiUWI4ubIQi1M+vQx8cXOcXDPxMKwNDSWg/vJJX3/h15pb0/s4XeV2
	 U2Q+LJauDJtJX6/KA8KikjsYDMrnlrprGdNMVKb51XAq25SMu1B4fxBtxEctHBypbUBXi
	 QgZG1VT0SSz9IVJ0VZ8Nc3bCR106kSlmVfKACGPV7TDYWc4OUcLaeFL0Uuskg8u+mvLlZ
	 2IogU6NvLr4N47i9MUSeUVnGqsFv68C2MqAiBKttoQOUcd0D2nNRJdTzAPugSp44QSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492421;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ux0EGHPV4GtKSsrenZ/RW9iQRm12VI2P6Lagc8070uw=;
	b=16kKWmIG8hKVz00FisvsjdxMR0I8d67nt7+jP8f8xH/YEQhYIUr6S73BST/FIB4E/dRM
	 GlFsaZyPtz2w7Gzs5VZT4ukZSO43W/nZ5umuquSgWPcJb87r7IX2Dajamwj177He8zOV+
	 v2hENH3JMlwBp3U94D6sjO6KtST1bw6tZIgrj0MYDEaDX4Gr/PSiRqyGddbnsC9pmxfxI
	 EXlNA0BWhv2I68cUf0zwO/vz75Y3xF95qt4hFxlqLhwCBK1G0Ifh8ZLDPVxXZBTLSHlN/
	 BB8xxn1b2+bUSMOEc+1daktjOUU6TuSbTNz8zKU20zSpmjk4Z0fmlLLmJQCTFzkPWyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SkpTHAC1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B7F1606A31D;
	Thu, 17 Dec 2026 07:27:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SkpTHAC1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40C391F00936;
	Thu, 17 Dec 2026 07:26:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797492421;
	bh=ux0EGHPV4GtKSsrenZ/RW9iQRm12VI2P6Lagc8070uw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SkpTHAC1Y98xcZrQBsw9nJ/AXXeaPkqaHPmZFgZBc16uXjkYAhNW5f6x9zgIvld8h
	 E9pBNQFjhHx1DtWU2pGLNTRmWZmDu1CpRNBkgKgv1yb+KyXXnghrbQwsqsWnDjEO/z
	 jSP2JvGpTp34f9Rb01Oviu5ggn6L4JLDTM/IVTuDl47UHt4ZFU8zILrZ98FdEBhYwv
	 tvxsy+IbPkqtEorNCFANco92lAQlTakS8twBOrOeoxnRhNvOu4Z8DgnDuNzM9G6g0b
	 Xo6I2Y5IT9sySYD9BOqd/3jYULZzVv5wgJstIhbvLRfcuQlbdRqBKlwA+uK0iMKAZ3
	 PPjUrINtUeeEw==
Date: Thu, 17 Dec 2026 08:26:57 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Igor Velkov <iav@iav.lv>
Cc: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Anand Moon <linux.amoon@gmail.com>, 
	Dennis Gilmore <dgilmore@redhat.com>, devicetree@vger.kernel.org, linux-usb@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Icenowy Zheng <uwu@icenowy.me>
Subject: Re: [PATCH v2 2/4] dt-bindings: usb: vialab,vl817: Limit the port
 numbers to four
Message-ID: <20261217-intelligent-burrowing-tanuki-459b7e@quoll>
References: <20261215-h64-usb-fault-leds-v2-0-2ec9f8eb7b14@iav.lv>
 <20261215-h64-usb-fault-leds-v2-2-2ec9f8eb7b14@iav.lv>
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
In-Reply-To: <20261215-h64-usb-fault-leds-v2-2-2ec9f8eb7b14@iav.lv>

On Tue, Dec 15, 2026 at 07:22:00PM +0000, Igor Velkov wrote:
> VL815 and VL817 have at most four downstream ports. Limit the reg of
> the port nodes to 1-4, as genesys,gl850g and terminus,fe11 do.
> 
> Signed-off-by: Igor Velkov <iav@iav.lv>
> ---
>  Documentation/devicetree/bindings/usb/vialab,vl817.yaml | 12 ++++++++++++
>  1 file changed, 12 insertions(+)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

