Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196702;
	b=2RU5jievDXY07XHxwF6xcaBsPY5kPcmxqv6FSqbks0NSyVlMRM+lRS5IS6I577d6Q8Tv
	 07oADO8RmhwTw7nn81RmzBRKb8phMJ9jgzAaSfLBkafTeIieYXoAPzV9OokJFdATHJOod
	 EbqpRgYExdm4uB/h1aarOtjBPrOQ6PZ0xRuXLbwuNO9iOXFtKwCR1inVaiWUhiVGz4xZu
	 kKbCiXu6KK0Tq/0LscdQTuUD/j8tLCKUsXDJYUDfRLDHEjfQyT/lJtrMpxLjZbh+A8HZD
	 UPuafC2HoDADkgt1fE0uR/oqJHHfA1GhxWfQDNiv5kkfdp3/PN8Agp7w9cchUUiuAxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196702;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=48ehkpVtrBMI1jvzBL8a7QP6Knj9V/SLOwPaDKxdj4k=;
	b=dcLO4Rfqzx9d5r+2DvMm7r0LERGu7Uzzp6vcHAqBxzx5TXiNqvyNK1weYdFWvUdZJ239
	 CIgGUpoHHj66s4f4PH/V0wrK1RMLbLv0lm879Nvv+cKHd939nemoNH9bolCDEPT4zfBhl
	 VSf/vPZmInMhPhzTcpZ1SdZrzDFPsvMMIUVlWZL95VCNdY1a/JpycVAHDEs1TcWVvW10P
	 LYisY415sXDQo0pQtxyP6EjIxiBzW9AxX4X7vwxv89A6fbM0AdyPlRp8HWnFP/t7et0r3
	 nIEFIUd7xKfMZMwuYaxq1mJaEZvTKl0xA0uDFvtB0GGer8PUOmI16w4zW/OAuaLsq9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MfWbIhUf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=geSrx5PA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98379606A31A
	for <linux-usb@vger.kernel.org>; Wed,  2 Dec 2026 07:31:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98379606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MfWbIhUf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=geSrx5PA
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pB9j018973
	for <linux-usb@vger.kernel.org>; Wed, 2 Dec 2026 07:31:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	48ehkpVtrBMI1jvzBL8a7QP6Knj9V/SLOwPaDKxdj4k=; b=MfWbIhUfFm31MO4d
	/wiKjRJOHaxElCckqiweg64gLgpVmWiRRz2dX5geUvRrZHGg9NAXe1editLl6wen
	ts73iVRQMgw3nWAabz7opuAOqmKUO5fYRNaD+rUVkg7+CPydSEIBaW13T9uUtv4x
	aIlOMmg69jv0P86Fv1l6OXn1BK90EF4AU0re0n9sqwZyCFXVaLWfHZonIWRo01uK
	VnnAm2QXYcI5IfVxPwF+65TI7DoQRTWw3i6Am3d3+4GTj6tDcQyjEmSCZnbHWhyO
	KQgF00dvq+uMT5XXl9ztwEBmLOT0rDVeL+XhUFFjJ6Ykuq9MzkqfsKsYFDF6OePn
	tBujKA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k0a9we-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Wed, 02 Dec 2026 07:31:40 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b427e5a37dso10896345a91.2
        for <linux-usb@vger.kernel.org>; Tue, 01 Dec 2026 23:31:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796196700; x=1796801500; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=48ehkpVtrBMI1jvzBL8a7QP6Knj9V/SLOwPaDKxdj4k=;
        b=geSrx5PAwoHu73qj1nlCgOa+tzLyrpedv/sjJTRctRkrAiuWdsF/3ilOYURuHZOEVX
         6BJVkm4QLkTfCjJ5TdPffoL2E1hQkbzYxkz8Zc0exUmfLNE2bBLX4qLcDgvvTRIpuX3b
         7Ai2ivxudWcDzysuPS5IEpdssvOTq90K8f3BHMY6UXtRm8lTZ0lmDiCH9gRZyEs/TVmy
         XdBlbuG/9kQpeK0Nt/daHy4qgKTUlnjl2jKqyS8vUp8th7Zv56cuphw6yjeq3iZbnsO1
         YoO17vaJN2mc6FODmjw/A4E7bSjEvlJDkFN2jZDohP+zBwnzPzK7d9l8x/hlAq9rXyVS
         8jDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796196700; x=1796801500;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=48ehkpVtrBMI1jvzBL8a7QP6Knj9V/SLOwPaDKxdj4k=;
        b=grUeRjeT37+uHd5vC7FXf38UlrDj0qtGlsLGl0hJotr2PMIsyzMHw+FIdVb1CcSrMY
         Odq0qsyzxF+VNGMdjH8iws202gDdFpVnWq/Tyom5RVSDZi1fVk57z7y3tDAQfZbuIJrL
         gGy2owAtqiCltJUA0HYN/ZUdrBbSprKYHdW5RyATYNgi3uzq+FSebWdtK3Y3iYfn3Tmi
         eBlSHGc0sEQOCWcBP+Bal7m6X6GMYOitfQ/QkHPm8saZPeNDf6rYJyveP2lh2UOVFkn9
         arcXTOlFE0wygwmxPnbb3gsDG6v6/U/uhbXy25oQ4zLKYc9q+tsmKTOMPxnMgx9typYf
         coGA==
X-Forwarded-Encrypted: i=1; AL+hErHTRoZFUCxz10z0wdkBinLEcoHvux17Vheay4ZuqUC48iIlRsKcV7iQk1W4OdhMUIC4U1H00TIDH8E=@vger.kernel.org
X-Gm-Message-State: APuU4Z+QAmR7Uqwqd7y7oRauMumb+g4pyhNuM2A6GnjpdbJxkz94G/0u
	P24RtbOqDvELqVZ1DsjuboNVoEVQy8l7IoZLmjDGitQ+AXZpDXuMYKQv3mMhdad+wrmzC4ejc2l
	AcbQ69S9BVnMFnryRiKbwGTzJocGkvVS6D+Y4qzDyzf9uyt993UZUM2JpAoOzBf8=
X-Gm-Gg: AZFdTZeQs3ayclxPMsVBjrB6z5TtGa3floi75DMzuBUxW9sUYJSrLTpojQfmc3AFRYM
	glV6yUSttioZN2g+ZF+2Ig04CaLcSi+D7AeIGf7s7mq1ULBtg+Gil7DoBL1eAe1EODCuPmKu/PN
	qZUtq+a50enQNmi0ZVpnygtmo2jXi3d+7GyaeyNL9gHDW74tNBdNnUEnd0akZlppKjPTOtcev0I
	ViyD8t2wY+NonywlNQFaUXJCNvZktfSOqCTJNBin8nC3Qvbd+iNvIxNZEjs+FV5futxUbL2h+Cx
	v+AO9iEpyYeFhkbaYKTOBYbd4uCG86YOkgAqX0ffYeuGg9o5SpwCa7GEXFxUwCxvDKpkaKNYe0p
	qReCxD5tmPpws/LXdaysgtQLdN2o3B/iC1jmKpk5mfyKlIc/acQepv5RtOh5unlcBgUEeSxLvmo
	A=
X-Received: by 2002:a17:90b:3d92:b0:3b3:b621:4026 with SMTP id 98e67ed59e1d1-3b41c55a4aemr39948071a91.0.1796196699570;
        Tue, 01 Dec 2026 23:31:39 -0800 (PST)
X-Received: by 2002:a17:90b:3d92:b0:3b3:b621:4026 with SMTP id 98e67ed59e1d1-3b41c55a4aemr39948037a91.0.1796196699085;
        Tue, 01 Dec 2026 23:31:39 -0800 (PST)
Received: from [10.217.216.99] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d639fdsm64401898a91.10.2026.12.01.23.31.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 23:31:38 -0800 (PST)
Message-ID: <2b4e34ea-96f3-432e-8296-21410d5cbee2@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 13:01:29 +0530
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
Subject: Re: [PATCH 3/8] clk: qcom: gcc-qcs615: Register set_hwmode_dev
 callback for USB, PCIe GDSCs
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
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org
References: <20261127-usb-pcie-gdsc-suspend-v1-0-485a08ffdc6f@oss.qualcomm.com>
 <20261127-usb-pcie-gdsc-suspend-v1-3-485a08ffdc6f@oss.qualcomm.com>
Content-Language: en-US
From: Taniya Das <taniya.das@oss.qualcomm.com>
In-Reply-To: <20261127-usb-pcie-gdsc-suspend-v1-3-485a08ffdc6f@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyOSBTYWx0ZWRfXwhjQnB9NDe+T
 ZwoDk8JyZ3s11avKwR9WPqwaj7/jwlAebBhxCVTaCBbcL0BEE6GxHv7Tcrx2c+ee2YQZZRq87tb
 4huTFky4wQxREvS4JhwI+BvXCnwdyv0pmKUnSk+Q/eJ/OvTHOWPdnIczn8QAR+h2oJuamoLviCf
 0CQNRG6zNOwVTTvrFInvmKj6bvSGQ1NqQaQSK5OfUYUgY3B7EDpfvaI16Uo9r7sS+11/4AZxUG9
 HR18/xXPKlJG+xabFMYFHdx7ozJcSm9WOoQwCI55L1PjdiN7kArs/sr8JkZSykGpaGQ1C5Yn7/G
 DzvlkTKA+PnewRP8gDnipM3TArSbh5NNq+02H3He7dZVX+4GMz47Os9LDl7IWH56KH+quEZ/lTe
 RPr0gunMPdAvB/Yh21JBlU6JCOkm2ebnyUxcGGR9KNM7mSyjqm99Dgr08p+DwbRaMYQf6Qi2+TN
 wk5G9CstO+MJL0QwYww==
X-Proofpoint-GUID: OHFVQ3MWmIwPTwJDjOgVF8S7lvH6TUNP
X-Proofpoint-ORIG-GUID: OHFVQ3MWmIwPTwJDjOgVF8S7lvH6TUNP
X-Authority-Analysis: v=2.4 cv=I+Tw19gg c=1 sm=1 tr=0 ts=6b0fc95c cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=KJZPgLzwd5gOjotcJNsA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyOSBTYWx0ZWRfXzJw1rkVIh7bD
 OTqSEG78YE6yiW/XeLVWyPdzVSe0n76btnZFzyNUXz4v9JNxvEItfqTeD330ZN9HS/EpShD3wD5
 IGzU3UzzPjEdG4KF+KIPZwGK67OQlsw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 clxscore=1011 malwarescore=0 spamscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020029



On 11/27/2026 12:27 AM, Jagadeesh Kona wrote:
> Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB & PCIe
> GDSCs to allow the USB & PCIe consumer drivers to keep the GDSC ON based on
> the requirement in USB host mode and PCIe non-D3 cold usecases.
> 
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
> ---
>  drivers/clk/qcom/gcc-qcs615.c | 3 +++
>  1 file changed, 3 insertions(+)

Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>

-- 
Thanks,
Taniya Das

