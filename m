Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797826990;
	b=Mpo7os2lb+Mk+EpFZofAfQjShw4jSaGHopffuqqpmY7677eSxVxptvyGM+LunozPggcz
	 28L+TDT5us/FwaHR1vjDDUzfCn6Xzi8SPzDvcGlo+loI2x5ZQgM9Jf+rSMgmeCAd9UWwt
	 tUmKLJy5xI6Xs6RY3nv0jSyRWFfNYZXRpdORkbSE/FETK2J6yDvCWNp4YhJfckfANQtVn
	 mJwOF3zPxrWuaDOLTafATtNdOeM6mKznCxXUBnO5ZXsidj4E2exq/kQJTxprDfYkpE8Mz
	 64scwED8oPT02HPcO6KQybzxe+ylu1d24NOxkmfrmCq+dOJZ/CzoKIYpsnxaSq47AmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797826990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=CSLeNnms0uu9ydH/UX9FiGjVsYqJVSPct28k1AjSnho=;
	b=HsdCoN5222R0i+QQv0wF/i+MHt4pzIgXGWxTdDYhoVB+aNX6H57plqTmi0tArkKLGzmJ
	 +gGh3JJDqckUn+vJ5BwZ03WbGYYowriMBTIJJmxekM84afL0UpJJVrRsc16l5dc4Y1q/4
	 bNEdYOyEK+6GonufMmG/HudPNmcLDJNqeK6NwXPzmpNiWPZi78pcH3xU04e2RgN6dJa2t
	 sADHpee1hyG6OWVdkAXpuBgu+/zlbgtM1t1X/fYSa2nAsmyKcMq7SbI8frGYEIPHDEiIK
	 MHYxMWuYrU92IoQuuWvyuOSUS6i8Ykd+cUQ0+IupUPYNdoc1TFzmcLtJepLTdQYlYbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="swQE/qrw";
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4560606A334
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 04:23:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4560606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=swQE/qrw
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3282db206d3so9763554eec.0
        for <linux-usb@vger.kernel.org>; Sun, 20 Dec 2026 20:23:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797826989; x=1798431789; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CSLeNnms0uu9ydH/UX9FiGjVsYqJVSPct28k1AjSnho=;
        b=swQE/qrw0EOXUStq30ePXzwrGVl+ylcF6qkUXXuMtEZUf69mjGlxpE5/DwGyAcTFMG
         qrXu1HjOtrmuSOSwoSQvPnDU34RjcD3jq8HBunJ2lG3+nlPiEteRfCeeQUj8nrynsWqv
         4eOwyHDK3+2KgKtlWcStwb8JfWFudym41obuaW9lEBV0FilmoNxoVz3UG3c/KRGG6et+
         pxhu1HHuJFnLW5t6eTo+q/CWZxurAM1oJ62lohmH6ajniC2cnq8/narFNnW3VRwhKIhm
         CNjcxp+xZIn4Y/O3C2nZNK991NaPIA4q/wnm2ixkbcae6THZWkXkRUO3fR7uW+4wkATA
         eTuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797826989; x=1798431789;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CSLeNnms0uu9ydH/UX9FiGjVsYqJVSPct28k1AjSnho=;
        b=Iyghr/MKemUDTMTycQkKSDPJbnrZsuKFkz5Hw5Cl6W/gHvyggMTEF29pDUbrlTXY0F
         hTW665DA32qYxEa1XbyIR8RF6Ybkj5gHCq5obp1B9h0U8EqCKka0k5iCM+UZ7JXhDZIm
         8cfzz739+dDS9Y3o5IILgRLrUb9HvG4JSoTF/9zfvB846YBvR/4CNkux5gTgEF5A+HVV
         TPScsihDNn/KhvbxuZD/NPYoFTj9iH9l00lc+f/SBRObBzreB2DOjhc6VuZWCyljPMRD
         9LYeKs4FZlY9GCYPQvi1ypS5LdXiDClw1T2iCM1AxniH5O3Y4inAf1lB5ExhjFbUMdLu
         u0zw==
X-Forwarded-Encrypted: i=1; AL+hErHGfkPg5chxy/u1aHH0J7aF/u5kfLIPsWGwpA9TKcrxPGMh8HNuuZy7kPqmkfB3/cbgRUHcS+D5RjE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIL2FFPEh8x066+VSWBt2VcHqmtPhxZU6BQRfWcuz/pwnATpS8
	i1EIDojUtq2/yuN95OLILwX1numu5Gl9YAH22tQ3mVNob3uldlYrSyF7duf0RzNS2lg=
X-Gm-Gg: AZFdTZd2zaq3e44Njg6BhnsBQrqvw86EBh+NthvLhM5cQ4T2f59VjuY+Qp1i/E4EjGJ
	RJWqKbIqRCmceamLZdAZXZfrL6ibClQVticWlPCL2y96uLHjX5wuG5Ux1aHWSyhEV6UBROHjNsp
	UUT0zY/lQz3OjKJCzjN+PTB9EXP1tEPo5Mi6HnV9ld1aVh2vfIcq4LQFbOovV88+A0kTkuNBPwQ
	lY+XibuCjkQwolW6aoni6nxjs50BILrPgvpEVQK2u/27fJyq/Em5kKbIVS6ua6LrFBhArGdSTLJ
	BBF3l05D++C1yKg7mj9qnrUFwkLZNf5E5DRhqNpozvCjMsrzJJNyNvMaBAB6S3/nTO8fpqDNXwJ
	6zeUuYwySmojS31/3d4Hos1IgXNWI0+pk5SmwBwg6oaSsfd0SllaNhKu0mTr/1CoUX+k0v+QWgJ
	BYMo7VaV/Nfo9qZlXYL4OFPr7K//2g3ziaPXfLtrMs5+gzTZvG5EzqLzuaXfZbeQNkxBfdnDCkM
	0jic+LSah9PMQJfTKqShcY4VCNaHHDzkEFI2WhYE37Zy+odUo64F+fcMOyJ0NXIhwacQ/SMCTh3
	lPsoEGpBnJYnoVHr0JCQ8f7YlybAoW7QMPRlKKT1rM7sJ95AWaE=
X-Received: by 2002:a05:7300:6da6:b0:38a:b193:6151 with SMTP id 5a478bee46e88-38ab1936342mr5068018eec.9.1797826988431;
        Sun, 20 Dec 2026 20:23:08 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a363e7csm20587670eec.17.2026.12.20.20.23.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:23:07 -0800 (PST)
Date: Mon, 21 Dec 2026 09:53:05 +0530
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
Message-ID: <ayipqeqQNUI4ANQJ@vireshk-B250M-D3H>
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <20261218-sm7550-soc-id-v1-v3-14-33971f121835@inferno0230.in>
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
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-14-33971f121835@inferno0230.in>

On 18-12-26, 12:25, Aditya Choudhury wrote:
> Document the CPUFREQ Hardware on the Camano SoC.
> 
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml | 2 ++
>  1 file changed, 2 insertions(+)

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

-- 
viresh
