Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994213;
	b=NZ7t1KHiXFHSUQdoYBxK0OxlGXKBILlTt3K4AFxgahOSmKPm4Pwo+Nh5bPpEVScYomyD
	 AbZ4gWxLF0bo+gbbPubhok4ad6L112Sq8hgNVmUqMkDlt6r7vQUxtm5pFZcuI5U5BTsjG
	 T3F/a8VfU/ULFjt0+KIbBi2mN/cJ8xxsCMiFrA/n0u/9KX0gdqeFcQk2faIpG5U/mI7TF
	 Jp+x/j3R+H/bNeRD1eTmyEqHIT+67VOfYZSMHo3lbz1NbDPhtzFwt5jG0F/IwfZ5rr3ej
	 Mb6bS3lH/d9jRb9ZnrDKOblJj5U0mH5YlZjIiitKdGkn1kaBtngVSYCk38rgF/pKhgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994213;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qxWLCDUbo2MMfWuK2SIi+vzl/q32EnqCUK391jiA+84=;
	b=JKBnAFGnlo6EyIh45w2TGwRndjEBHPkhnsCf9WaXX7wGV+/jmk16gbMYtxZLMTktIjW+
	 FNRc8rgdB/Px8m441eV9v5/VHsFiDA3iAXI4GSkNIm655QGMP3IwbJthuZ6yMn7u1t/0V
	 D3TrAPv/HLtzVK0D1SaDRpV/Pa3iNfy1OzO5dLSuvrk1/ZDEi3iyhJfWcmU83OBqrxN0W
	 8xaXL9GDxelEhqDm3ZSKSAbqgwSQ384EFbKwU00tSIHLtyuW7QIystIFV4GKtDgltm4Zg
	 hMZn6W9sHG/gH/AQyGxaknlXfbsKcFCUFVHMBLByGg2iJs0Ba1cB0M9ROkL7VCotk1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AFaAo0oT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wr9q7KWV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B1D3606A32E
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 13:03:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B1D3606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AFaAo0oT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wr9q7KWV
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pN4D3882581
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 13:03:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qxWLCDUbo2MMfWuK2SIi+vzl/q32EnqCUK391jiA+84=; b=AFaAo0oTFDaOgn1e
	dLe+tC1pGyMH1jAkLvHY9yrs0xfoMf1plfZKDpcfz7Ne8jnkarFx7t7q8yEd7be7
	IeTa86NtaIPNHEkujkQrNNQdRABOKN7/IroCezT9DHzxTEgHBv1DRJUSMy+0o9Tk
	KLPQqBTUS0xteCdycos9Yswq7GmubK30+bsVNUL0Dz+PxKBiSu7jimqlV8hMfZHY
	vdy2RYKlVwCh87oRr+Z3KG4+dMmEoUALZzyEqpGUhaUjRub5qEDCTy+JozGRollg
	T20kjODih7xiRqF9ERq7uBcVkcUbRuqCtxCvZm/WwQUedkUlCaudfK50gcsKeK5X
	xDq8QA==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv1cp8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 13:03:32 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d2b1f60da7so19195137.0
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 05:03:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796994212; x=1797599012; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qxWLCDUbo2MMfWuK2SIi+vzl/q32EnqCUK391jiA+84=;
        b=Wr9q7KWVdM6ngRltbXrx4PxjrCdh94osA5Zyf8RKTdDUrC7BV48fwuiOqmoOaYDLm0
         9PvGFQDDY1JHeDLT3Vk2KOLiMcKIZX62oDdq8/WexFBQCC2SEry2keI2g8EBazCdPX98
         MHGqoyD1oQAQyKMcBux1KQzTEbS4ZPkOLsyPsRcLOzDq1LGBDcp8T+rO48o9MEE6AC/P
         NIBOFY23LP35cfgxwPkliZpBVorh4T4fuCi27qpI9OMPIDawG9tD3oIvvoWeUsjah4CZ
         3AClyl9auw/o7fsJDg8dsN7QeL1EdCEcS9o/09AvZncCP/1YXmciquDRh5bAMGb2NOrX
         Ct9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994212; x=1797599012;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qxWLCDUbo2MMfWuK2SIi+vzl/q32EnqCUK391jiA+84=;
        b=FMHAWpRENhgeF2VRsrSAeXthVuc/5qz2zgGZ2icQfanGRPGyvqzrP+6qk8RqT7URbs
         Roo5/Skt2neRF6h8kNei/kcgpAd2KvYktelDjub7QIRDpEsw0bz4U1tTcLV993ZuhCba
         Du4N2Jy8araQiKEPpmVLHB9Uzs6+OvrEoZEFvNDIDmeC1T+kTk+AefNasNTDh708izXY
         Fi+A6b1gvYCzH5lOIPYM4NLKam3H2vVyE2Hn0jJ3fssbfKf3p2xlwz3Gn1xDYSahbLki
         2MjNz7rlfv+t1ZlGbN+LYIINQmuJOHGNGuXe7FRk02HqF1uiDE7hrWQSVO3z1nfmrqI3
         5HDA==
X-Forwarded-Encrypted: i=1; AL+hErGBo/H5pCVVUS0kdGlHMkal2l26okh5EzecYMHWWRkKwBhVsONwh7idWhQQhxfaMwEuhXZZlHkThhQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGp2Wc69ZYZ1+sRqqnXwUy/UZykG0xB+9IFOYTj2AooZdnmxGjI
	NNy3ghIFqCi+QQswo7rP/NEVp0pOk4p+6+CrMenOueLkbLa8EGHj1r+oJ2OU5uyFbnGt0y40NeQ
	2GDquo1O7HunDf83jH2ZkFSCSBmfCKoTt0VXIWQrrK62zpDi1kk3TfXBcQRUstNE=
X-Gm-Gg: AZFdTZfOInwVFYqsGgfBQl2gSu2bsGqQ2w9jPbvGC07Fv1DbPWTW9GvT6vS8JRfHQX/
	MrF/VbE73SHdG6BKHxQW09zOQcKxUMIrtWkNhqvEssGia/twIYFBoi/F3u+FlgCkbVEFpExonsO
	97octyThjnxhmqHn6cQid1ePpR4hwqYtSGurR4/ASeSX4pZ9458CYtMevOBQGe5Ihpie9m2YyA6
	6da5uycGg221383F36I3nWpaFcl2L8A7rFXqEvs8D5/k+bfEhjXl860HAY0eSlsfQYfe0PIG+Vz
	myH3dqfTo6+Sc1MBztQIyPWf6/CamqTr/d4lXcAhkwOUSZnVfhkVSvSqJdXP+if91GACKQaK/cc
	unNSY8A1NhX+MLVyuefJ5d4HnQfPG8L+vifBb6NTugS5BW0SgbBg+CvTGWnxtoApDdBk1EtM=
X-Received: by 2002:a05:6102:6417:b0:7db:3a85:7ce0 with SMTP id ada2fe7eead31-7db7345caa1mr1229709137.3.1796994210712;
        Fri, 11 Dec 2026 05:03:30 -0800 (PST)
X-Received: by 2002:a05:6102:6417:b0:7db:3a85:7ce0 with SMTP id ada2fe7eead31-7db7345caa1mr1229600137.3.1796994209890;
        Fri, 11 Dec 2026 05:03:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c160a381d9sm677849a12.24.2026.12.11.05.03.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 05:03:28 -0800 (PST)
Message-ID: <30ade22d-d642-4235-921e-5a83c221f765@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 14:03:24 +0100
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
Subject: Re: [PATCH v2 7/9] phy: qcom: combo: Keep the PHY GDSC ON during host
 bus suspend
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
        linux-pci@vger.kernel.org, Prashanth K <prashanth.k@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-7-9d9ef2e48434@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-7-9d9ef2e48434@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: S_wC3g-WHTbzNfAm-GmGyJbXX3PhbGEP
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1bf4a4 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=9W9U_xOxHLDOchfZAFIA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX4w79EK0Tr5+c
 erq1pzu51OkkWR6FUX4wb/6mSaBdm8OiMp4xskdDgIAi526qUJHxukKT/ossoiUIPQLLple7orb
 hRUofJijtGl7ZwNlza9IVJ0UBTpH0whMyZxo8x+Q+u6CI56z14jkFn4HROm/oj6bwy3FZbhzOcT
 sCTf1Y2Z2Li2tH2jSh8cqmxqquHR4ueHDyq8UqXWX8GXyK3g4eSIqnO/uyVL3BbdxSw3gCm2m0z
 nqofWAuOEYS61V7gSUXQzm917hqDAWGcVI7Hf7Ml14fwhpbySpU0j5TD9QmTNDk1OmDc0DoZY30
 fMA6bMgnHuRCD0UC0PUOcJxkeMUJhEimItT8oQBlDFFGvBdm7d41JxlX7mbkQOGjJF4mEyekf4W
 ApVLTTcXZJwFFXu0z0Vac9afvhhZjzqY5JZJnmEhxwsCjA9Mphw2DXRZyf5r/A8md29ienWH6P0
 ner+sELfwjcrkRoqERg==
X-Proofpoint-ORIG-GUID: S_wC3g-WHTbzNfAm-GmGyJbXX3PhbGEP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfXxFKBSRC2JJPh
 h4f1gt6hcPY1InT6nkZLrQ5C5TINdYeubiGPRayjc0Hju6JDlDtjpe3RvgqOIszFU4iy5JZDmsD
 gc3EL/5LP4FlRNAbO697b5ABWMI48wA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110051

On 12/8/26 4:45 AM, Jagadeesh Kona wrote:
> From: Prashanth K <prashanth.k@oss.qualcomm.com>
> 
> Keep the PHY GDSC ON while the PHY is runtime suspended in host mode,
> so that PHY can resume without losing PHY state.  Allow it to turn off
> when init_count is zero, or when set_hwmode_dev() isn't supported.
> This allows PHY to consume lesser power when nothing is connected.
> 
> Signed-off-by: Prashanth K <prashanth.k@oss.qualcomm.com>
> Reviewed-by: Ulf Hansson <ulfh@kernel.org>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
> ---
>  drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 14 ++++++++++++++
>  1 file changed, 14 insertions(+)
> 
> diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
> index c560accce5ed637594c25e82b52b5541bd68a542..cdba749c0649aff7ba19782dd359eb0b646632b6 100644
> --- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
> +++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
> @@ -16,6 +16,7 @@
>  #include <linux/of_graph.h>
>  #include <linux/phy/phy.h>
>  #include <linux/platform_device.h>
> +#include <linux/pm_domain.h>
>  #include <linux/regulator/consumer.h>
>  #include <linux/reset.h>
>  #include <linux/slab.h>
> @@ -2592,6 +2593,9 @@ struct qmp_phy_cfg {
>  	unsigned int pcs_usb_offset;
>  
>  	bool invert_cc_polarity;
> +
> +	/* true, if GDSC must stay enabled while this PHY is in use across suspend */
> +	bool toggle_gdsc;
>  };
>  
>  struct qmp_combo {
> @@ -3432,6 +3436,7 @@ static const struct qmp_phy_cfg glymur_usb3dpphy_cfg = {
>  	.num_resets		= ARRAY_SIZE(msm8996_usb3phy_reset_l),
>  	.vreg_list		= qmp_phy_vreg_refgen,
>  	.num_vregs		= ARRAY_SIZE(qmp_phy_vreg_refgen),
> +	.toggle_gdsc		= true,
>  };

I believe this probably covers all PHYs supported by this driver?

Konrad
