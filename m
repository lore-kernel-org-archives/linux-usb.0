Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797311151;
	b=OUiFMa+r6FNcA6g2N3VAVhsj1xXO77wwOr95L3T3ifkV2wvTkCXfWflyfFKGVcprjaZs
	 qhc2CZ/MZ9+m74091LZ1IkhBurqpYxwzUcOoAG8xf4lqAjkbLx41Y8r4Kr9GwkflPGMPe
	 tSn1Eb8rvTiNjdPzXIiAvgsbpRuoatbQro2z0u/JPwNIzyzvdKCFtGtsQPiMUmYPKfXRV
	 50581Bb7aboRMoUfSfzC0FpaJyPo7ZUhHPDyt3cpxFqvpfPpVU/+qjAhuJdaOAeQvFzIH
	 JcWCg7MMSJ9A27ylHMxLf06t16i2Ffml7B+Gg5JGN3y2lz9MxUdBw08JMz6+0WwOUaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797311151;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=K9p5AUdikKfOD+Ulp1RbpLfozCeBl08IX8/1MgIjqLo=;
	b=lOSJs1dEPAUCrswSWsJAp9GkMrAGSWnbb5ift5XAfBZvD0xdPzW+NzaPfz3aBq9C4ICQ
	 bS3nsVVRPIEn2CR1xbIEMlDYyMwbKughSTPpSsNgM6yYdOmPewovY7NiF9NTfyTCBYHYk
	 cqGTw5cyAGdL73IrfrJB4UFhy1yu79ydx4skcIt0G23xmT4xePmTtaqBjvm/Gz0/6llGd
	 OOYnL6L9LjP/1oR7nt/XV4DknY1r4MUb2X3N5BriRiEUHEFrXW7n2Yol69hxs8KUZOJji
	 /2hzTcNjIi9Y8mZ3Ffdfde5ATAdf+wf0yX2dKBQqXx7WVbB5SAvfeRR42rMgRngdg4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OUAw4OPh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B2CB606A31D;
	Tue, 15 Dec 2026 05:05:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OUAw4OPh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DD411F01565;
	Tue, 15 Dec 2026 05:05:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797311151;
	bh=K9p5AUdikKfOD+Ulp1RbpLfozCeBl08IX8/1MgIjqLo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OUAw4OPh6GXpLbuOWtJWux4I/aymezQ2lZ7giYoAZxh11apc8K5POECHmHz8/ogGu
	 +4ggIbYQe1DvbcupQazro/N6cdsGqfUc+FdVvDJ8xmHoaN53X6DP62vcCdANVfN2VJ
	 47nhyvFYOom8zIar078/Dnc82fPYLCB6Yhhr8ECDi3S04QqnUHPY+GaxFyHsap/HJ3
	 o3NVW5B6qj3o4m/qLi3uSZlquh2mLPiQX6gSnTLbnR4w7VVKOHodzPOi0+grAWGSk3
	 7vnAUtlq4mwCjwD+bkQ84NIaVAiKsmFq2cdwzkfXL6A/2WXvmrKEZnPVdE2F84zy8z
	 +Cdv9/7tJXggw==
Date: Tue, 15 Dec 2026 06:05:47 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
Cc: Conor Dooley <conor+dt@kernel.org>, 
	Chunfeng Yun <chunfeng.yun@mediatek.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Conor Dooley <conor.dooley@microchip.com>, Rob Herring <robh@kernel.org>, 
	Mathias Nyman <mathias.nyman@intel.com>, linux-mediatek@lists.infradead.org, 
	Matthias Brugger <matthias.bgg@gmail.com>, linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	kernel@collabora.com, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/4] dt-bindings: usb: mtu3: fix
 mediatek,syscon-wakeup enum indentation
Message-ID: <20261215-broad-malkoha-of-blizzard-da0aeb@quoll>
References: <20261210-mt8189-add-usb-support-v3-0-c013073fe561@collabora.com>
 <20261210-mt8189-add-usb-support-v3-1-c013073fe561@collabora.com>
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
In-Reply-To: <20261210-mt8189-add-usb-support-v3-1-c013073fe561@collabora.com>


On Thu, 10 Dec 2026 11:03:49 +0100, Louis-Alexis Eyraud wrote:
> Fix the enum indentation in the mediatek,syscon-wakeup property
> description, so devicetree checks can validate again the third cell
> given value with the ones allowed by this enum.
> 
> Fixes: 0cde051e5465 ("dt-bindings: usb: mtu3: add support mt8196")
> Signed-off-by: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
> ---
>  Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




