Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797560941;
	b=UCtiiJW1skJiHwmxqHIcsJp2eMHfpR3qYs/+zNgNpuVHhEkEiG9UWbp1KhqhDXBA3mdX
	 91cpfOCQ1KVU6xIzarmJvHCcB7Vhb4nOBD/K0WIiO89ykm/fYwETCOCCK61SKkrNqwC82
	 YW6Sp2VywD22jPdkYmqiHGAz/dWQ/nW5BnoCp8NcRMFDPt3IJpa+nzsR1WMd8g1vDMnTb
	 UVzOdhmqF4onrC17KWaK6uit+ix8O/auuUNy7/YHySN+eXBYQJTy0+bLAMkInrUHNWkHi
	 aaB1sMuk82BGLapYdjdVbLTrZG49ZXv8QRaZjthiRtoNMNCiarZthMeewCuwCaUQ5zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560941;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=0lUmggApGvUbsQQuTHKyKtMiToPdUEkn1uDxYIbn/wk=;
	b=It/16lJTm0Y1EtKgGjnlYd1sVuaye6g2x/nkYhnCn8jBgnUwj+rOVDwvlaoKlu2lDqLL
	 NtPDUPYnh48ViaCGVe/39hc8qW/Yy4F1tSbFgV/bkJnZUkM5CY6jYMacSSwZ/GAVAXpt1
	 pC0gwui0lmd3MPNq3aFNYpUjFsrzFYy6NbJbH/lb+DhUyXngaArtbfqlMp1Nbg3FSqzzE
	 5Z3gIuh2nH/X/ZSsu43oab3bOqGG+tgK3eKx7T2YsggIymq8ziXtPiatmfgbSQdSQ+lJn
	 SJBfAHx1Ur936xuy1/NF63CVoCqBR3AI102enpMwi87flO5Zsw1PJzO8sCGKRZ/C9DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IFWta4ry;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C4AD606A32C;
	Fri, 18 Dec 2026 02:29:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IFWta4ry
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60C0B1F000DD;
	Fri, 18 Dec 2026 02:29:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797560940;
	bh=0lUmggApGvUbsQQuTHKyKtMiToPdUEkn1uDxYIbn/wk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IFWta4ryhCPybVY2rBkHeZuzuEba1x3ruyzqzZ+i3eGjvzzWDOoxqnWjH77+qQIWE
	 j8CYx57+MeJjah1tcSYtMAVWBKT+mzsfbHxgGfUuZQQ3yhfjdNGmoS0QdE5SNmhZEZ
	 Ik3igfZq7vYbd40ePaC5iurgibXisWqZj64C3b3/bWtzx/VlWgnyxw9Mn+wsEmLhnd
	 O6BIY7BCPu7C2cQs+X1PrQfha/O4v1y5pzuU5HQHwUv7LDgvg6jzQTANAtFH0ZFCqG
	 bwPm4TAw51sf55OmCJChMcUqjGGNbBSIRvwIdAiXashZwEfHmLNzZ+KWKeG2If+eD1
	 jsXwHeCOKR4Yw==
Date: Thu, 17 Dec 2026 18:28:58 -0800
From: "Peter Chen (Qualcomm)" <peter.chen@kernel.org>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Xu Yang <xu.yang_2@nxp.com>,
	Peng Fan <peng.fan@nxp.com>, linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v2 3/4] usb: chipidea: msm: keep the glue device from
 runtime-suspending
Message-ID: <aySaaqEWl0H1JlDc@hu-petche-lv.qualcomm.com>
References: <20261215-msm8974-hsic-chipidea-v2-0-0e15b4f3ce6c@oss.qualcomm.com>
 <20261215-msm8974-hsic-chipidea-v2-3-0e15b4f3ce6c@oss.qualcomm.com>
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
In-Reply-To: <20261215-msm8974-hsic-chipidea-v2-3-0e15b4f3ce6c@oss.qualcomm.com>

On 26-12-15 20:45:06, Dmitry Baryshkov wrote:
> The msm chipidea glue enables runtime PM with pm_runtime_no_callbacks()
> and nothing holding a usage count. The ci core child does not enable
> runtime PM, as the glue does not set CI_HDRC_SUPPORTS_RUNTIME_PM, so it
> never keeps its parent resumed either. Right after a successful probe
> the driver core's pm_request_idle() runtime-suspends the glue, and when
> the glue sits in a power domain - the HSIC instances live in the
> USB_HS_HSIC GDSC on msm8974 - genpd then powers the domain off
> underneath the running controller. The EHCI register file reads back
> zeroes, an onboard hub's connect is never seen, and subsequent bus
> accesses into the unpowered block wedge the interconnect, eventually
> taking the whole SoC down.
> 
> Take a runtime PM usage count on the glue for the lifetime of the
> controller, so that the domain stays powered.
> 
> Implementing runtime PM for the controller (CI_HDRC_SUPPORTS_RUNTIME_PM)
> would let the domain be turned off while the bus is idle, but it
> requires low power handling for the PHYs, the HSIC asynchronous wakeup
> interrupt and restoring the controller state after the domain is powered
> off, none of which the glue supports. Keep the domain powered for now
> and leave runtime PM to be implemented separately.
> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Reviewed-by: Peter Chen <peter.chen@kernel.org>

Peter
> ---
>  drivers/usb/chipidea/ci_hdrc_msm.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/usb/chipidea/ci_hdrc_msm.c b/drivers/usb/chipidea/ci_hdrc_msm.c
> index cec8474d7a95..f7a8005ed39d 100644
> --- a/drivers/usb/chipidea/ci_hdrc_msm.c
> +++ b/drivers/usb/chipidea/ci_hdrc_msm.c
> @@ -262,6 +262,7 @@ static int ci_hdrc_msm_probe(struct platform_device *pdev)
>  	ci->ci = plat_ci;
>  
>  	pm_runtime_set_active(&pdev->dev);
> +	pm_runtime_get_noresume(&pdev->dev);
>  	pm_runtime_no_callbacks(&pdev->dev);
>  	pm_runtime_enable(&pdev->dev);
>  
> @@ -279,6 +280,7 @@ static void ci_hdrc_msm_remove(struct platform_device *pdev)
>  	struct ci_hdrc_msm *ci = platform_get_drvdata(pdev);
>  
>  	pm_runtime_disable(&pdev->dev);
> +	pm_runtime_put_noidle(&pdev->dev);
>  	ci_hdrc_remove_device(ci->ci);
>  	clk_disable_unprepare(ci->iface_clk);
>  	clk_disable_unprepare(ci->core_clk);
> 
> -- 
> 2.47.3
> 

-- 

Thanks,
Peter Chen
