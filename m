Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994183;
	b=Oz69FOvDjGO1wILCegbgkBlqsGq1nf+rmeOWAH55BOVJEKqYgHCkIAFrTLHUNqUQuZei
	 gVkve3dyrUH0iVgC3j7GTDwKBnZBjKPASl1TpLH1O3y5x4I9rAf1oYFrROQl6Dxk+coV3
	 m9FoVOjfmf2e9C//VJw/Z3RSv/1gv1j1FlSzYX4VDuiR/A31QeN0yiNf0x8CqKAt+PGmI
	 zM8ruHOV8sT6qD1+MiIK0LtWTakwJbKL8FJQ/tIOJKRmVAbsZfAtW5nxZhbhsBJzsEu6G
	 gGX8KQGHlLYH287VClBHvsGMm8rX4k6F78A9xZVZHGiHvPmQwcQ0wzguGiRtQ6ap/Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994183;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=f9UHKaQ7ZRG5Nm+ONIxfFGTQyBr7rVEujnLcYd3hXlI=;
	b=dRmc7ceggMSKbYv4IDorXM8dA/J+DmcxLI7NDrJNDh0Ftsoy0RGnWmbh9up5ER5awLaw
	 /nz0hlwbTknNVHduoCUXmmUW31mSvdK2wtRYPi3pKj/5V+nPEa1HzfSPzJE6e0KPQW8bf
	 UQaQ30PLo1hB/H4BsSsacWFtIIp7bdrEVp7rBpbA1zPfH8be6m6mzvfxHfMhWjtFFtwI7
	 BMD/HXTIrLjBXM2qvKdiXELNL4wtXvgTzbWn+OHpW47UgmpsTv1YifbJzUTMvEVNXNbmF
	 0uxXO/XX97W5Fh7r2jBibg3GcGVN18BF15DtTt9osZ+puxWfN70oEBnO53sgxehtLdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SmVhY2nI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CFY8ES8i;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D68FE606A31A
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 13:03:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D68FE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SmVhY2nI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CFY8ES8i
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8po9P904609
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 13:03:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	f9UHKaQ7ZRG5Nm+ONIxfFGTQyBr7rVEujnLcYd3hXlI=; b=SmVhY2nIvnwcyhCj
	V694WoqkC7wXKW9hqJuIItZYtGl2Kx9GovYiixibrOP8Mb3P6w7jFKAwVdgIBisO
	DCzvnLA/iuCK4MB1V0+Zbf9I81D/s4XuLPOIMEVo7bUrP2jPuCOz2Qt41IevChur
	YeOQPF5lBX3FlE4DsSin7YZdYeC9ALSRuzSfHmiixp3VHuiFFoKvFb7VN8jC1MWQ
	HmNCny4htLSTO/wcnhXYVX+3LdRyus1lWfqdxVu4S7mi2L4a3mivLHYtkOyIgEQ1
	U3Yti2+7YMQk3dAPROGGWEqIiaMDM/6ieEDs5UDGACb78O4feBlSbMoA3BYWxQVu
	AKo6ag==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpafqf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 13:03:01 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99af36c8b98so9235241.1
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 05:03:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796994181; x=1797598981; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f9UHKaQ7ZRG5Nm+ONIxfFGTQyBr7rVEujnLcYd3hXlI=;
        b=CFY8ES8imQhgcMa88uWHOG6TcQyzZxVasl6sbz5mCZu0d2RL/CN948Ro+iXG+MQhAA
         F9q3aOS4R9JRI5Q15RwmrS7sFmHQ4LYqLZPBiw+C60FOmuT8Z5fMdRJIlNNZu4bPzlcV
         lew0izqx3q9Kcn7I7RHhP9kOjCKueA50L0oKP8MvfKADjwcAAuflHqGj2rOfAka9bKDw
         JxTFSaa7FIjDEnY1I7Jfr+lD2TIB63H96f1zZqzHPhxF4jv7/9nDOsBJqZAcOD2/mSee
         LC9gdjxgfggb+98OYKkJlE6DZuDsOKRsA4gsEWWZGJ0JZqJMi27yTJIoiiyMIycOuyha
         AbGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994181; x=1797598981;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f9UHKaQ7ZRG5Nm+ONIxfFGTQyBr7rVEujnLcYd3hXlI=;
        b=OpD+g3Ap/nZQ4CvDqvSnznSVBxa/5MZr9yAimvQhvyVCwBFALCUHDed/GrnneavShS
         eUwbhzF9DvLitUmD51qW0hTGazU6zYTRsKyTbg8cGgIENi5yXCfzhYi6JH9ns+8TLICK
         uqqjKdzRCuTburg7T4VGFJ8tj8WeF3X0K1WRNYG5b2jdj8+isgKk7G1WrSchldIH9nRF
         m4DzcH9lvnsPUflvdJmX6Ck6NQeo03DLfXPqSnfAccGF8XZfBqwoUPzFawRpGpot1nit
         zlWmJtuQ1SZUGjG+bRHhA/vs7D6AREdB0CnPyPcIqUTS811HKo205wsx+vvcxBLfIrJF
         m/6g==
X-Forwarded-Encrypted: i=1; AL+hErFejEjKkaH8s74jR40lZCSHaE+N/Xp9IioGPI1lhYLv8fOMSA0L2eXzNDSqls/N8MWnFYvjI6hGFjw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFtqCfa0fFX7vSqsEuZRfBgY1lpOWeVgpFgzCYfxwj0Y14DY7n
	MZPpcbGsHn8zD4vfJLDN/yrb9SiNmU0WSl9f5yHcEiUlfcWilDdNowcLnKcNr9Oiure4fUsD1vb
	g2V6GEKrvlkjy8/inKv2VviFdvdn161gT3DHWkUVrh4w1pp7oaqeMvBs7W+pxno8=
X-Gm-Gg: AZFdTZfrpTBnbcVDYh159Thfu5DwFvRh+CrN3qIyYm0oZqozPpib4Rv0yWJA8jEYWDG
	yzroWoyGmWRZBZNeUAYjr+hvR8HpSI9TPs1Fo6arySJwwLAQTn51+GQI36w/SpNufSg7RVQYF9i
	qJ08jcKPOpp38K/iT+I3syrDlr3Is+/4gz+ZHq2vUbD7wNE7tXr0G/xJGbWjCc3TTZpLcoL3YfP
	uhT8aO3zakPUtu9qRFyGQL0rgQ8NpetAsjriNo1KYZ7+ZpIZioyiVS44DZ9DWfNato6zlEbxKCs
	q/S0VQkSi88BvSIkewkzv3ntcf/EIcqxutgLTKRf80+JjFeAT3r4jgSUfwG/MT9Zx6GhFGC5KFY
	z2nMLpZ//yIgylclRPkWwrbe/Q7607YqlacfEHJ7ETlFIVBUAs+ugMG02wTAf/ApWHec37eg=
X-Received: by 2002:a05:6122:e006:20b0:5f0:47a5:5b02 with SMTP id 71dfb90a1353d-5f067685a78mr1760055e0c.4.1796994180453;
        Fri, 11 Dec 2026 05:03:00 -0800 (PST)
X-Received: by 2002:a05:6122:e006:20b0:5f0:47a5:5b02 with SMTP id 71dfb90a1353d-5f067685a78mr1759976e0c.4.1796994179903;
        Fri, 11 Dec 2026 05:02:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0985528sm78063666b.44.2026.12.11.05.02.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 05:02:59 -0800 (PST)
Message-ID: <c595f067-b3e1-4924-8661-6ce654019df0@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 14:02:54 +0100
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 6/9] usb: dwc3: qcom: Add support to keep GDSC On
 during host mode bus suspend
To: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        Prashanth K <prashanth.k@oss.qualcomm.com>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-6-9d9ef2e48434@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-6-9d9ef2e48434@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX5EqafEoUwN0w
 WkBSs0Q9tO7wZD/y5xSAQz6409jPLTs+b8iGjne+651IQvqxhKbyLSxAtVyqGaYBHGMINiMouZJ
 mcTKPEe31GyJVt4Ry+8xnUStBQjfp5g=
X-Proofpoint-GUID: zEHBHwuGhI8zmsy2BU4eaaqrp6uCbDIG
X-Proofpoint-ORIG-GUID: zEHBHwuGhI8zmsy2BU4eaaqrp6uCbDIG
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1bf485 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=j4lAi5ANk8ZcDuiCTJUA:9 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX3bRcLHTkQbMx
 86ib3F3i40Z1APW3wzcz9VY897DoJp03pOYFspbLMzkp4KPbZP4Y/JKUe/o+wa5ujZ1YFzbMbbB
 G3FIMZUsHLGPmcClJflwgttseKhwzVo40qzqy8O5+U5EAsvMO7az8RllB29E46hAGt/idKoAieZ
 dmubJIS128Yl4UjWW1RCATwiI/vjdsPpth2CZaGGOt1OpoIU/HkMNxMtLXU5xwC6hUuTltR98ld
 fFkrQHhrwcwn3DrWqYEZ4AUR7lowkdV5MdUqrBNdE++ae/afEHw5zd2Qcuy57z1SKAd8yLDsosk
 wekda92hcTIPMsJF2sJ6nL6j72ZsiqHOmrRiQ9ZTqunW7lzKKTiKRBywv73DPv7EIUI4rCQOYY8
 P3Xle1cwga8Asgdjk2zVwZrJ+u8gfyBiA4GpM/q5EInXRdcJW/aiyzAbaa5rrBJwjPNVSGRCo9Z
 ZcVnRnSQvS/KtfBsM2w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110051

On 12/8/26 4:45 AM, Jagadeesh Kona wrote:
> From: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
> 
> When we perform suspend in host mode, there is a xHCI crash seen on
> resume. During bus suspend use case if the device is wakeup capable,

This goes in the right direction, but we're missing the 'smoking gun'
as Claude would put it.. i.e. what is the difference in the wakeup
case vs the !wakeup case that makes this a problem

Konrad

> the GDSC needs to be kept ON to retain memory and avoid SMMU faults.
> Set GDSCs hwmode to true to keep the GDSC ON during suspend. And set
> it to false to ensure GDSC is turned OFF during cable disconnect or
> non-wakeup scenarios.
> 
> Co-developed-by: Prashanth K <prashanth.k@oss.qualcomm.com>
> Signed-off-by: Prashanth K <prashanth.k@oss.qualcomm.com>
> Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
> ---
>  drivers/usb/dwc3/dwc3-qcom.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
> index 850e377aaab6bca8f411f0bbb6f8dda5de8baffc..0b514a6b2869150807ffad28ef4c04da42bb4067 100644
> --- a/drivers/usb/dwc3/dwc3-qcom.c
> +++ b/drivers/usb/dwc3/dwc3-qcom.c
> @@ -13,6 +13,7 @@
>  #include <linux/kernel.h>
>  #include <linux/interconnect.h>
>  #include <linux/platform_device.h>
> +#include <linux/pm_domain.h>
>  #include <linux/phy/phy.h>
>  #include <linux/usb/of.h>
>  #include <linux/reset.h>
> @@ -410,6 +411,7 @@ static int dwc3_qcom_suspend(struct dwc3_qcom *qcom, pm_message_t msg)
>  		for (i = 0; i < qcom->num_ports; i++)
>  			qcom->ports[i].usb2_speed = dwc3_qcom_read_usb2_speed(qcom, i);
>  		dwc3_qcom_enable_interrupts(qcom);
> +		dev_pm_genpd_set_hwmode(qcom->dev, true);
>  	}
>  
>  	qcom->is_suspended = true;
> @@ -426,6 +428,8 @@ static int dwc3_qcom_resume(struct dwc3_qcom *qcom, pm_message_t msg)
>  	if (!qcom->is_suspended)
>  		return 0;
>  
> +	dev_pm_genpd_set_hwmode(qcom->dev, false);
> +
>  	if (dwc3_qcom_is_host(qcom) && wakeup)
>  		dwc3_qcom_disable_interrupts(qcom);
>  
> 
