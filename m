Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934236;
	b=svDiDWCmDYaS/tjFv/1Qes1gM94MFy6DHYV4QtxmQtx3COQPlX4vm6+2oH3OyxGN3E9U
	 R+5rmkW3H/rTacAluohPdmxs16CZt6m63vwTyR32Ys03BPTeI+abxo510yLW2/6FapRa8
	 11O8VdAiskyEH+nB2/v94t85sGfIbZtmEdNpihKuggD2IYj7x8fdYaHyo0hongeUblED6
	 16/uELD8r82Z0rsXbyf/IZdAEzMFDR9UHIZfDOvNjAE6DjYMLPJqG8hdnsnspbFQRukJ2
	 Elo1xGn0vqJMDJJjq0h57gj5k1/aP8Pu65Sx/98QtgSWIw/ptIa1/MbrOIc8+PEeXZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934236;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=VveTaEWkmim0uk6r/efmS0gAU858Sf8TCEE7AZHFO6Q=;
	b=OPempxFYPaliKjHGF4UOraDPLSqOcudGVfOXDvLrsr5jMHhIWBLqpKmfxE0avhsmUqMi
	 ZXCdJ8OWSs7tCErNa3YaznzNcO/bu6Y9i2H2RMN7UqaYXl1mc9Q3png1hVOLKBXqwEsZq
	 ovqYaMttW+FReK5zGP0+kMAPsvWZynIERDPVXv6HYA0w/WffLHkrXcjZqy/OGGONkyhGx
	 FMZovxGRAn7YV7BCYPqW0a/HavhjeH94gxkVz0IYuNBmE7IWIYOBtl1OwuvqLLAZ+Xvid
	 BLog5HUMEFfR8cHrU6eJUFTjkUTFXexpWIjL3f0UgcxmksPRSN6D5bMxasW0X7Sr9qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GviVoqcI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06232606A31A;
	Tue, 22 Dec 2026 10:10:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GviVoqcI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55A631F000DA;
	Tue, 22 Dec 2026 10:10:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797934235;
	bh=VveTaEWkmim0uk6r/efmS0gAU858Sf8TCEE7AZHFO6Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GviVoqcIfcp4CmoUJrn/uGIdtc6Epjsmm4gX+QTw5PX3bHL+8e6zckAU3nslS/ONj
	 p/+zQaZniCawHIRjkhy+aGV2vkvoIWHEwZ8RxW/g5Y51d+AqgU6BBXXHccmRri6ugJ
	 /+74kjOUF4RSaKFGv8E0VltiRhJ2l7BT+mgiGxqi1RsMAbvC5d+VU0kp29yUNev49d
	 gxi8Pbl21n6dj5/tiMPvIA/MdX2gS5ZLRZgWlGFS3rcoC1Uytmhqk+zSPyp7C81Tb3
	 bjFjQmrbj1/yWPXiNIQF8Z795mAbuUmSiTXGITjwKH/3bDJ7B5V5jVxck2J5enjd9Y
	 dBUObvpXtVv6Q==
Date: Tue, 22 Dec 2026 11:10:33 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Wayne Chang <waynec@nvidia.com>, 
	Akash Kumar <akash.kumar@oss.qualcomm.com>, Wesley Cheng <quic_wcheng@quicinc.com>, 
	linux-usb@vger.kernel.org, devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH 2/2] dt-bindings: usb: qcom,snps-dwc3: document the Seca
 DWC3 controller
Message-ID: <20261222-cautious-ambrosial-dragon-dfafa0@quoll>
References: <20261214-seca-usb-v1-0-f96855d06256@oss.qualcomm.com>
 <20261214-seca-usb-v1-2-f96855d06256@oss.qualcomm.com>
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
In-Reply-To: <20261214-seca-usb-v1-2-f96855d06256@oss.qualcomm.com>

On Mon, Dec 14, 2026 at 04:43:40PM +0100, Bartosz Golaszewski wrote:
> Document the DWC3 USB controller on Qualcomm Seca. It's compatible with
> the one on Nord.
> 
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml b/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
> index dcc60562c58548d2bdc5761d804abb41c7fe240c..895c409d65d3ba73c84d84e865491cb001cdf591 100644
> --- a/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
> +++ b/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
> @@ -66,6 +66,7 @@ properties:
>            - qcom,sdx55-dwc3
>            - qcom,sdx65-dwc3
>            - qcom,sdx75-dwc3
> +          - qcom,seca-dwc3
>            - qcom,shikra-dwc3
>            - qcom,sm4250-dwc3
>            - qcom,sm6115-dwc3
> @@ -372,6 +373,7 @@ allOf:
>                - qcom,sar2130p-dwc3
>                - qcom,sc8180x-dwc3
>                - qcom,sc8180x-dwc3-mp
> +              - qcom,seca-dwc3
>                - qcom,sm4250-dwc3
>                - qcom,sm6115-dwc3
>                - qcom,sm6125-dwc3
> @@ -592,6 +594,7 @@ allOf:
>                - qcom,sdx55-dwc3
>                - qcom,sdx65-dwc3
>                - qcom,sdx75-dwc3
> +              - qcom,seca-dwc3

This should probably go to separate list with fixed length, like Camano
or other patches in-flight are doing.

Best regards,
Krzysztof

