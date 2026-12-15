Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360264;
	b=Nti1FJfhvcWb+P58rFHfYBiF5uK2P6IfoEq04y3i+6poIAQq66vtICqjL00/XH17FVuJ
	 E9H3kLWv2KHID1Lty382OWO+F6jqraZ2XHThr7rCBECkPP4aUJMwpjPbEv9wjclagmal/
	 z1fDbkX3BCV1ojLoBHssVIxZYnTt245BcQU+JByobDuP4/QyZ7OvtZo+xZnqSYgXT5HYW
	 BGaqEK2QR4A9YbRu/VGYgwe7VLI9Zi2gtb80Q2r9wPeH1P4ywCCRQa2t61WW5qOHhbxA2
	 TtSmI2BvaRM0zCLOjZiEdeNwj0imMJDoWXZFFq6mKVdr+BY3LiGTHttaUVzaIExPM8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360264;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Y0WyUpYWbydVeS0i9awbA+9+bEwxab3qNvuWDU1UtE4=;
	b=ZuYRHfEeheLH4lV9Je7AmM2bJTT35+LCGJEZOgHJoSBtmhFdxqhtVmX3C2zy3+HtdlZz
	 8t2O9vLxohe/Dy89Rw6alxDPm7k4BgXcGtCDW8VIxXhQQ8BTDkoz/8gYL2aiytEJXf9O7
	 o8CPmpsXLD92R+MTyCWgC4ugj51ektt/h5ItQWmluPZcLZ7z5ucoxyHv9UYImTcQYzTp2
	 kxBCH0M5NQzj1RfAT+cIIfHSq5ZKX5BQmE0ciJBV7h3WpYULYlA8tCujuUQjZ+6F0nNhM
	 0vKb6G7G/XNP5VhJEaJE9DEnpLldAGqB3Uf3SzgHek8iPtmB21S+cKM5URt9Ok7V64g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YHS8hXHz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YtAWlCXv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F59A606A326
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 18:44:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F59A606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YHS8hXHz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YtAWlCXv
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwqW71777924
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 18:44:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Y0WyUpYWbydVeS0i9awbA+9+
	bEwxab3qNvuWDU1UtE4=; b=YHS8hXHzgN+DukOLOgM8uytHMN/FKo6bYFHcQPi9
	RJnG4vfud8MLCSr+UoQtt6HARScC+rG3Ia+3RttQ6nuyJM3Nfiiwsgu8PoYv5Zxc
	PALQIUgGPZqO5zAuqrUTU4uCY4L+neGVmmAAJ6nRDxW50WRjDoocdDuk+GtvmVCw
	SThBZr08+WpZedaUfyWIkfRez3v6z9/U/MH+PqaL5F+G6F/bxlp4hhTOIGyNB54b
	WAley9alDMO9ygkqEvBa31eDpzu5RHkYxku7bBUzbdFbHIWNm7yOnPD5tDQ8MQIb
	na+EdcH6LFxayCYjb3I+Cn+xrYdDNpvjO2qbeV97JZ5z2w==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mkfah-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 18:44:22 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99089f9591aso285415241.0
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 10:44:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360262; x=1797965062; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Y0WyUpYWbydVeS0i9awbA+9+bEwxab3qNvuWDU1UtE4=;
        b=YtAWlCXvqqWKAtfFk0cSfSJYaanbEaD08z0utWndpKOIZfTBCCPiQpEiiJ+jwAaaNV
         jEUcsdScvGsUSKRQ6Wr2zLF+PAS7Q5wtBp5Qv2fj3vaKWoQ6wnDOkA5X665UKrvP42+D
         zt+a/lcWg85Nv4rPm3xbziJw43mDSGEJzlZO05pPx2G35NQV28fD7X86xZlBNmXaGabh
         D0pjJ7u4WOYrvlRc9q6y2DdqtOh1vyIy7MU3o7BdDRxZ1evj8n8bDqmzvXtqbVS8r+J+
         gOxS1R7bHa3BIo1yq3lMzkVLdmZ/ZuSFPPgYGzPhtDWP91R0gdPUGQJVfhUNQ7/m85Nf
         i/WQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360262; x=1797965062;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y0WyUpYWbydVeS0i9awbA+9+bEwxab3qNvuWDU1UtE4=;
        b=NQXzMkRkyjWWrKUug7+Px+FXAORmO5aeasauSCSQIoHC9TQ8krsjIwDAY3fxK6Qpgd
         QPEdvcE06d+JySRnI4eaT82nvjux4sTxj87RfUHkoShtkhXg6yu5PL2VpEJEUcJi2tc+
         43uLZlLH464Q2YPUpWEBaX6iZmnH4jNWzopOP5q+LTqcp0J0/KibkwwELkGlcYBVdRNG
         OZuQUw1o0FLYSbkzPrQYtwaRfz37Iz73AIFV9W1ed5TJpgHhTkM7sTPfhJvX+t/9+qSu
         zfwhovMNDAihZyneYioufnRG5xHjnTI6BPtWTvSSYuyTnYlqNxz9CgV2rQsEs6xSNMwd
         5o6g==
X-Forwarded-Encrypted: i=1; AL+hErHkbfnbUoDDrGKhWDlW/UumlvxOwENyD4593q5sjTer3YhdDXddjekA+h3qjiOVCnzslrx/hnt8vpA=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1pyKgbmJi/Jp6n21WNESuXgl0q1w7EimmAALR4VfoxZJdthIo
	AsUqu9l1UjV/++TVPktoIYLqYmoZo7nXkmjMNfEDHwcxqWOPeawiAXCTi5jWFT3yOjqsl8RPBi0
	KxfEs2B2JqhnPtJDAe66in2ey7jv5Sjz2eIs7VGqyQCL0Q+MVssBc8FVmB26otg4=
X-Gm-Gg: AZFdTZeNGqJ6k+0T/pnlJgM/CnmzeDVq/M3TiyE9Jg+U+nb6amfvvOonR+8RKpYqMX6
	V5laIoJ5uqVBDY/4uN3XM52Z21yLKB32TZUDEJ7RwipaG6fhn6m7Tl6hZic37jHsOLgHaFQrh2I
	bj3kUqNu+N93Ryb4nMy2VeShxU0vBB7JjOe2p1ul9jL91HZpDg2+axC8ZdhbnMdS22/ijX/etiE
	qbxWQtNFcYGL128eO7e/fY6V6XjmEQD7LkOd1hWvr7nH8YNAvnj9+GEAFh+B9cikaYn3HVPAwJN
	uUv6GDmph1Cseck/iX3sCdQtLMy/2uqX1mDCzhajLeEGSp6QFhiPzcMGxRw+Kf7ALHtQbtUCnVW
	j1JSEha6oGLVIdGS8NkRV+0SGofw8oXK1QtJgDNrmgZWhyFuVKG9WJOt3mYbR9yuqSQY1LyBmqA
	tkMJCY8RXs4rf0DbPYZES64qldzCg7lNRkF3NDDJmWYMm0URjq3WDjI6VJLNn0bFXEFE0CxD3Y
X-Received: by 2002:a05:6102:3f01:b0:7cc:26e4:1943 with SMTP id ada2fe7eead31-7dbd04664e7mr241280137.28.1797360261489;
        Tue, 15 Dec 2026 10:44:21 -0800 (PST)
X-Received: by 2002:a05:6102:3f01:b0:7cc:26e4:1943 with SMTP id ada2fe7eead31-7dbd04664e7mr241267137.28.1797360260958;
        Tue, 15 Dec 2026 10:44:20 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403ff93asm651013e87.30.2026.12.15.10.44.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:44:18 -0800 (PST)
Date: Tue, 15 Dec 2026 20:44:16 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Xu Yang <xu.yang_2@nxp.com>, Peng Fan <peng.fan@nxp.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Peter Chen <peter.chen@kernel.org>,
        Pavankumar Kondeti <quic_pkondeti@quicinc.com>,
        Stephen Boyd <stephen.boyd@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-phy@lists.infradead.org, Greg Kroah-Hartman <gregkh@suse.de>,
        Peter Chen <peter.chen@nxp.com>
Subject: Re: [PATCH 09/10] ARM: dts: qcom: msm8974: add the HSIC USB
 controller
Message-ID: <3x3rb2oumtiflf7b7vwasa5tbuft424brltof6athpqnjdvgkh@bavxk5gnxtbo>
References: <20260810-msm8974-usb-hsic-v1-0-e5f93ea76ffa@oss.qualcomm.com>
 <20260810-msm8974-usb-hsic-v1-9-e5f93ea76ffa@oss.qualcomm.com>
 <6f11fda5-43ed-46ff-851e-e571be749a31@oss.qualcomm.com>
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
In-Reply-To: <6f11fda5-43ed-46ff-851e-e571be749a31@oss.qualcomm.com>
X-Proofpoint-GUID: pOuY70aNtXIvlAYonFSjeLK5ZThbi0-H
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX7SOR+puQTwro
 kPk72pIZft8OVEdopXiw5yVD6OoRnI2G1kq3ow7ehmigi5nQfwp+JXsy77G+XigmTwvJcxlePnv
 MIPSpCkY21RpZ2Pt6XOfdUbnsvNuJy0qTJiF85MSbOUbwzfakrmBfZuwZ4uAeuH2qtWVgvF/Ymh
 uU9ICEEvLxuhjUSZWXBARGxtV4N3qilZiq6+EVEo4TkMnv6R345osVEM+gR6W1Z1ZKQSSMCT8YS
 fhHiiBUS35rNoAB/zijJI7wIMb1hQ/3xm26nafPq1JdXhoIXmzi68kxQm10MmtFn9ykhjL7vZ2t
 uXzQL8XYfMIYZvig8UFXzmCAD8JvPMffAmQs0bezO7/uuU6fHEq4aOp1ZEASl0jKFx4/VQ3n5t+
 8xYGHASCqRCO58tI0IEMV9/qvyNWL0VCGQXFLHidEEYQFXvOszhxWUCPBdcRB3D2Jp90VQYPYHJ
 1lnjgU6QTFhg7S3lieg==
X-Proofpoint-ORIG-GUID: pOuY70aNtXIvlAYonFSjeLK5ZThbi0-H
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX//35DhMjHC3e
 InTB+SgBN+8ua0m68wwwSYB3MDakksvVH9S6wTWsUnT0gpH5k62Q6/o1b0St5kr3P5HW2q6vehj
 fsFUqAoy0CDJwyT99+mr1D5a/jBZEN8=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b218a86 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=FM-B9fZMb5vGLN71cy0A:9 a=CjuIK1q_8ugA:10 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150074

On Tue, Aug 18, 2026 at 12:16:27PM +0200, Konrad Dybcio wrote:
> On 8/10/26 5:42 PM, Dmitry Baryshkov wrote:
> > The MSM8974 HSIC USB host - a third Chipidea controller with a
> > dedicated HSIC PHY on the special hsic_strobe/hsic_data pads - is not
> > described, leaving boards with HSIC-attached hubs or modems without
> > upstream support.
> > 
> > Add the controller and PHY nodes. The PHY is a ULPI bus driver present
> > inside the ulpi subnode.
> > 
> > Assisted-by: Claude:claude-fable-5
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> 
> [...]
> 
> > +		usb_hsic: usb@f9a00000 {
> > +			compatible = "qcom,ci-hdrc";
> 
> I see the driver determines whether the controller is a HSIC one by
> querying the compatible string of the PHY.. fancy.. would it be
> desirable to have a separate compatible for the controller itself, or
> is it more or less the same vs a non-hsic one?

It's the same core. The only HSIC-specific difference is skipping of the
ULPI_TX_PKT_EN_CLR_FIX. All the other differences are on the PHY side.

> 
> > +			reg = <0xf9a00000 0x200>,
> > +			      <0xf9a00200 0x200>;
> > +			interrupts = <GIC_SPI 136 IRQ_TYPE_LEVEL_HIGH>,
> > +				     <GIC_SPI 148 IRQ_TYPE_EDGE_RISING>;
> > +			assigned-clocks = <&gcc GCC_USB_HSIC_SYSTEM_CLK>,
> > +					  <&gcc GCC_USB_HSIC_CLK>,
> > +					  <&gcc GCC_USB_HSIC_IO_CAL_CLK>;
> > +			assigned-clock-rates = <75000000>,
> 
> Do you have any docs that would detail whether we can run with the
> slower, 60 MHz clock here?

No docs, but both msm-3.4 and msm-3.10 list only 75 MHz for
usb_hsic_system_clk_src on 8974 (and 8226). The 60 MHz entry exists only
in the upstream GCC table. It also wouldn't save anything: the vendor
fmax for LOW is 37.5 MHz, so 60 MHz still needs the NOMINAL vote that 75
MHz needs.

> 
> > +					       <480000000>,
> > +					       <9600000>;
> > +			clocks = <&gcc GCC_USB_HSIC_AHB_CLK>,
> > +				 <&gcc GCC_USB_HSIC_SYSTEM_CLK>;
> > +			clock-names = "iface", "core";
> > +			resets = <&gcc GCC_USB_HS_HSIC_BCR>;
> > +			reset-names = "core";
> > +			power-domains = <&gcc USB_HS_HSIC_GDSC>;
> > +			phys = <&usb_hsic_phy>;
> > +			phy-names = "usb-phy";
> > +			phy_type = "ulpi";
> > +			dr_mode = "host";
> > +			ahb-burst-config = <0>;
> 
> need required-opps

Added in v2, together with the GCC being powered on by the CX domain.

-- 
With best wishes
Dmitry
