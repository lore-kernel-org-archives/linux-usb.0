Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627686;
	b=cgq9Kh+CucXaMg5hctL3huhF3SD5VVhP4FhbEc2hQmaccIh272ec34/rso1OD+WP6qXp
	 7GuaZbKXIomjm42XJhYk+TPchc0WPgDO2nXgLRKd58ojSx+nR53rEhkvQkV9cejHqti/8
	 +41NAHmIUHf7KJU9mOGNbit+/ezt7qEJhndKprBoQgJaFT46MfEqze3bXVa+GV34+vcp8
	 1n74rpAOoVh+r1nIz86C0GVKUcndrXgsfGxwgLsmhNi7W94+i8YwDyv4MccR8OzSSFNoT
	 L2pLYxleNqvEt0eGDwbRYT2egcp9tMCcGDnXsXCPRYrauncM6H5PAEw+QJ7btQ+eBpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627686;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6beB0D80TyHH74gW7qB0UyPbAgr6tMj1YrM4j2FdSSY=;
	b=ZuhBHpEnKLlkzsb90zVWmKV0wF9L93xfMit0KK8PX5VWdHH7GBztSXHZcoR8RiynkbXX
	 gfJPDcJvEH9NV4bCMxeTkifIWnLGRpEvRkb0dBZ1oVOAAqB9StKSqdfZYfKcT+2pa3SBA
	 62nqPI+bLLEZaBz4L+6A83y2If2otjmgTXao89Oh1ao8pQgQ89fKvAjEK2YAy4N54uC9u
	 ISM84/JVcof19Vzq+74ee6B2/m14iBC9vk38FDqw/f8VXPNumSCd0nhYwldr6/4AaBpcg
	 U3KLrct/GQxmduM3VWmirM03uB6o6VggHIoJIqmfNsW6k9dO7EOaY+lTGGjlAmtv9Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T7T7yk4f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2D7D606A31F;
	Wed, 30 Dec 2026 10:48:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T7T7yk4f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B40E1F000D9;
	Wed, 30 Dec 2026 10:48:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798627686;
	bh=6beB0D80TyHH74gW7qB0UyPbAgr6tMj1YrM4j2FdSSY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=T7T7yk4fJ+DzXL7g1U/z7cFYdNt2/9C2erfyeL8dSlsMP+ipX5lRoYwmTQwd08kV9
	 XvlNmvfz+Xv6XX1Peigar/DsPJC1OqgskPCvmPTvFNQ2WWskx/7/XQuYc963zUfOsT
	 v3daAcZfjzxkGHRRqaEsszoIZv1qvPGirUzdvwOhgoNdTbknQDT2MxP3kNWHrZFmvO
	 XfZdlxju0JTKZLG+TGIBDLSDGHWD8sR4OoWICOb7OZFGtqLEGY1Mtx6bW1Tv+5nckL
	 6yQWfNYF6hKkZgA/WJiDV7Qtle8Y429TWbCNYbe28neatICfRJdNg1+tLxRZizYWSE
	 AKWACBCPHqo8Q==
Date: Wed, 30 Dec 2026 11:48:01 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	linux-usb@vger.kernel.org, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Fabio Estevam <festevam@gmail.com>
Subject: Re: [PATCH 1/2] dt-bindings: usb: microchip,usb2514: add the USB4604
 core supply
Message-ID: <20261230-spectral-augmented-sunfish-de7baa@quoll>
References: <20261229-usb4604-core-supply-v1-0-ac5baae11e54@oss.qualcomm.com>
 <20261229-usb4604-core-supply-v1-1-ac5baae11e54@oss.qualcomm.com>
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
In-Reply-To: <20261229-usb4604-core-supply-v1-1-ac5baae11e54@oss.qualcomm.com>


On Tue, 29 Dec 2026 20:51:00 +0200, Dmitry Baryshkov wrote:
> Besides its main supply the USB4604 has a separate input for its
> internal core regulator, the VDDCOREREG pin. Boards can feed it from a
> rail of its own: on the APQ8074 DragonBoard it comes from a 1.8 V PMIC
> regulator, while the main supply is VPH_PWR. The binding only describes
> the main supply, leaving no way to describe the core regulator input.
> 
> Add the vddcorereg supply for the USB4604.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/usb/microchip,usb2514.yaml | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




