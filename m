Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829086;
	b=kJRSrYnrVRRnMdegRCke7WSK6lR+xZK84jucGVjBXEcV3YObv2LUb01CApFwofAte9t7
	 +/AteQBpfpRhvx4apBCtHJdhBXg0EX+/S+W2k1/lw545ko2UmyevwEBugENOAoOFl//e/
	 rJOxCjc9uJibSBh9U/AFpFyNC5xCDS3FY/aElS0xlF7gVFzpIQsX+zywEWWtE3gNy4ICP
	 0Xo6mF1F/wYzcSppcmXSgRWimBWiV4Iz3WeA9GuA+uoSjPv3Dsb0tqRTCfl/aaLdGewm8
	 W8j6nx9zzLNZrl0hDGh7FSlAe48NcUiXxHmWDTCP4Z0dpfbQDiOAMdZu2qqbDxBzz5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=HjYb+UqLrSH4oqkeJd26JIgw+luzvhgoQlnp2FYSVQQ=;
	b=g1eR+zV2TRnwejCWZC0t4jtaWUYKA3ScRD2Jez8Yr9Isk/oPzblWjFr+5v1YrGiTP42u
	 aWqcGIREEhQGsg50MlyWd0zdR4cac7wPfd2Xl3b9VA+aIE53YzhjDL23Hk1dZOij1kZD0
	 4MrNH80xMwwMTtiYOkprVSnrnoWvuOo5nC9Uapz4K0AAG/W8yFp8p+w4ZdRgVYe6JIu/K
	 ZEZvegGwM3iX0BvOweXdUjgm0u1SO5490uCBsm6IvUT2gaS3wgHaXacW6trbUg1Gjj9Ak
	 +YEfriacMajttVmQc0BHUsYk3Ws0sTIk6eeehspS8WlJVymOBkwP7AAjAztnlbCzoSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=R3cYDJg9;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1985606A337
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 04:58:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1985606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=R3cYDJg9
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38ac0618b8fso880705eec.1
        for <linux-usb@vger.kernel.org>; Sun, 20 Dec 2026 20:58:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797829085; x=1798433885; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HjYb+UqLrSH4oqkeJd26JIgw+luzvhgoQlnp2FYSVQQ=;
        b=R3cYDJg9knYkwhEqTlJbeLvn7f9XtaJAT06ww7iWyT09AV45/6/QSWo8jkmOo+Cw57
         NVQROwWLxwGjXgj6o9pXTxpQ+sK7rQKSpKJyaiTHvRY57xYN4AfJYiUgGfc6v1E+0aje
         +zIyXBxkS2EW22gsTTrxcJ9BHeIjHJafQL4ONaF9YHHH4xpo7XSjkpqZCHr1tzmtMfg1
         VXOG0hDe5VqQy6YDL4AYAAO3q1o12jlsORUhlKcPIqUtoG9EaHw/u0hU4M5609CvXURc
         dCbzPycRsGo1OdNYZ5PjwIZbmLVHVaNbH3YyNXRBpg8deEqzpd0B+qXtlMPN+jMvt7og
         HghA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797829085; x=1798433885;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HjYb+UqLrSH4oqkeJd26JIgw+luzvhgoQlnp2FYSVQQ=;
        b=Wd+1czONLZJ+hQ8QI/jwR+/6Ics82WlOavpProRHKmiBBWzou1qEZTI4Xh+vbfZ7WH
         PCV8F8w5NK12/S6BZjQXIfh9bn/a78Gl+K51BAgwt4BbY1IiYRQfmTzRt69zkJK8e3ZB
         p87Xw9nIlB0yeKkPUSZjFFDU8520d4ZJD/mg/rvN+n8BH9PBdXeqogHrBJXVD4HZ7EFB
         L3RhhygQeorvXS9JolX2kDkh9pOS22OP6wSIxQDmKKbkTknHHYLXy+dAXt1P7KUia7YT
         YFQiacmuCa4jQUZeY6/QwaVFmkB42gx9Lqs6FB7rqinMrd8Vk+M2DPgGGJBcYHZOlERT
         LIvw==
X-Forwarded-Encrypted: i=1; AL+hErE+1QgC2ctTJVp8QbEkIUDiqASA3dO8AT+ipxkg20zKSmZNEZCu3Nsq3P9SkaDn+tpzBq1Ln0rtH7U=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuFr6mt4r5xDjdfHP5jfgX53MueOp1L/OSWBVAjIQZVXb36TRF
	+ezMTNt/3ti1P1ksardO3+guVNLQBFKCh0dgpeCizC0m/j/aZrRCinLVgpYmTihvpj4=
X-Gm-Gg: AZFdTZezyJBWGm45+6ktyf2EbGmusaSTBGgm2b5Cdd7w28Qb88VWcQmFsqmqbgLak4C
	TbRCzekuUqEgWnjmqcgqtfLr5HQnVZSBYmQjIBlkwgJCbtnGNNY7Swia/HH6EpXYppXR4OvuRqQ
	UuCAnxPGoSziHop3MO4E4xAtBX3PmWL4dzmXqoPXXcX0u71O62vm3U1uJpZQgrkk6WI++gMCOO+
	HfQQy4FXQwYsMCmbHaVEAJXKX9vzOTnfEpoAa2fFlcZqBF53ucFA7pNLE0QKBMdvpVM5AbecQnZ
	/FnnmuywwnuXh0x3AiwGfCanYm2sndUz8uagtKg34WD1Cc1vbPDDy9qKsQWTNffFNKsjVtwFku6
	xJk7DEo0l1SCjUNJW2pxGC1Q5S1/vlDotVR3Qu+6dfY+9/RgMHh65fri9Nl79ZsyeVpBEt8PKV0
	V+HJ/k6xUmInQA2GytvCP65/uB4VCyBO+wXu6PZxUEEc3wFHkKCkpCQPQ58mpjOcHYhOcXiIfvN
	s67ezc062Vr4wfA1camBA+R2QtOiv4lNM0b0z4L1dRKJpndKJQkb8s/0ALfU5pYhkEdSKgX1y5f
	i771uZvycU8tfR8DziYpLrO4BvphZUIDfs6d0M8BNCheNA1loRtK
X-Received: by 2002:a05:7300:4354:b0:386:b0ea:327d with SMTP id 5a478bee46e88-38a9cfe6483mr8925559eec.5.1797829084620;
        Sun, 20 Dec 2026 20:58:04 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea2bcsm20812073eec.3.2026.12.20.20.58.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:58:03 -0800 (PST)
Date: Mon, 21 Dec 2026 10:28:01 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Amit Kucheria <amitk@kernel.org>,
	Thara Gopinath <thara.gopinath@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Robert Marko <robimarko@gmail.com>,
	Guru Das Srinagesh <linux@gurudas.dev>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Wesley Cheng <quic_wcheng@quicinc.com>,
	Frank Li <Frank.Li@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
	linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
	linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
	linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
	linux-mmc@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v3 14/23] dt-bindings: cpufreq: qcom-hw: document Camano
 CPUFREQ Hardware
Message-ID: <ayix2UJqNtlvZtYL@vireshk-B250M-D3H>
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <20261218-sm7550-soc-id-v1-v3-14-33971f121835@inferno0230.in>
 <ayipqeqQNUI4ANQJ@vireshk-B250M-D3H>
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
In-Reply-To: <ayipqeqQNUI4ANQJ@vireshk-B250M-D3H>

On 21-12-26, 09:53, Viresh Kumar wrote:
> On 18-12-26, 12:25, Aditya Choudhury wrote:
> > Document the CPUFREQ Hardware on the Camano SoC.
> > 
> > Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> > Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> > ---
> >  Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml | 2 ++
> >  1 file changed, 2 insertions(+)
> 
> Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

Ignore that.. Applied now. Thanks.

-- 
viresh
