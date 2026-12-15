Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797311151;
	b=H66BiTR5lMS1hvCQDt0FSzCvtcrNbeIRejyrNAM0GxRXkp3jafO3Al8Kzv58vsahGRnv
	 zn9k1AIIcvT6/kRo1KI17dlM+S5FB1VPWk7k4tctfu7xFIhKE7KgdKqKi5AMMO04KVLci
	 raY2DHjUtGEJaVCjT/8JLa7WXxi6YdTXW3Hn/MQNjoDClIpAHQZExGwERZpcO3OxPmyxg
	 7EZU9mkJEYniYAXLtUmEJwZrIWfAzqYKYQQX+jgzDYURkCDsAkDqkRk06bUatgVvskgeY
	 860hYrO7du8ZhJNXUAp6W3UbUvVtMCUNaU1mnePQncqm7U1ZvrIY5b1Oduf8QiQEkkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797311151;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=M6u1o88fl20OZYlD8iE0R2Nk9ArBkXF/OJ9AtWVomtg=;
	b=qNZkIqgYIm1xBzUjffbYgs5W77HJgrD6r5RJBCWBwct6xXsFfNSbMLgOpdP7xosouOOV
	 uxNn/2KidJZ0CEmPh4tLCMqNavVEmK1wp560UiVsMvX8C1iH+nmHZrnCNOgg3io7OPAqG
	 qUceHoCMip47tPJmNolpXBwW2gIjVCgJVTVdiIzEgW0QMFs8Woy4Yje38w31YKCG1kI4V
	 EwoF0HwF29JrMhW/q9w2mxOx9qW4jJt79Z59fbwDsdseWhRBdM1psaPZw/XcrxS56nPxD
	 xtH24yL/tl269At3YwtodJW/B/IylLLMOLNtNOPTHZq3XtNCepQVtWHfaqcTlPMDZ4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fRpvzH5g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD56E606A32F;
	Tue, 15 Dec 2026 05:05:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fRpvzH5g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DC561F01564;
	Tue, 15 Dec 2026 05:05:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797311151;
	bh=M6u1o88fl20OZYlD8iE0R2Nk9ArBkXF/OJ9AtWVomtg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fRpvzH5gHr+rvgASutvXceVCl/uYeeK2nA40YWep/tL8OXT8VLL1q6hTcqVjaAIgF
	 a+Bbnlg75/XDoZyDAKRn3sk8Zk38GsHCeBHvxcYxFyupuIqSSFe5A3KVMS2gDiKTaJ
	 y6oDC75mJ/qAeYmzKwv1ISjcfC89XDHd1EeE2VJcsMBrH+aU4RKxbTOeHlWeE1GKmK
	 sI2X5MsTE8K38UieveISnu9Sgu+qmMqZN7PwIR8/RNmQzBf1Q5qB1ssr55oSybNGbT
	 9nO+H+4hu/37cPC5C/TA7Y/sluU05dRDqkJQ+CLmHQzVMknxL5RMkzzh1V5o+SMUNL
	 Neqzdfx3md+gg==
Date: Tue, 15 Dec 2026 06:05:47 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
Cc: Conor Dooley <conor.dooley@microchip.com>, 
	Rob Herring <robh@kernel.org>, Mathias Nyman <mathias.nyman@intel.com>, 
	devicetree@vger.kernel.org, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Chunfeng Yun <chunfeng.yun@mediatek.com>, kernel@collabora.com, Matthias Brugger <matthias.bgg@gmail.com>, 
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, linux-arm-kernel@lists.infradead.org, 
	Conor Dooley <conor+dt@kernel.org>, linux-usb@vger.kernel.org, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: Re: [PATCH v3 2/4] dt-bindings: usb: mtu3: add support for MT8189 SoC
Message-ID: <20261215-hulking-dainty-kakapo-fbcad8@quoll>
References: <20261210-mt8189-add-usb-support-v3-0-c013073fe561@collabora.com>
 <20261210-mt8189-add-usb-support-v3-2-c013073fe561@collabora.com>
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
In-Reply-To: <20261210-mt8189-add-usb-support-v3-2-c013073fe561@collabora.com>


On Thu, 10 Dec 2026 11:03:50 +0100, Louis-Alexis Eyraud wrote:
> Of the five USB controllers present on the MediaTek MT8189 SoC, only
> one (0) is behind the Mediatek USB3 DRD Controller (MTU3).
> 
> Add compatible and wakeup control for it on MT8189 SoC.
> 
> Signed-off-by: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
> ---
>  Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




