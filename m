Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337946;
	b=eVtef/SXLMKGVBwjETYdUrNFXez2J75+XEFr9ZXAh53tpncrKl/ZAWiKqq+Tg9rjKJNA
	 e6w5lzPqlKwM2LELpQBC0+NeSKrktwkQvAfWrwAFy53mzm0yoOW2ZjsiYxhyf2bkgShFq
	 zRDhDDRUKsff3AIx4Pak9MYMNPk4FOfDwqclVsCbi75Vh6xMTRZDdJoZPKiN7bHKba+cH
	 47Oi/HsDnI0+4YgxYPmGxp2SOFN4tUddJs+B0mJNsraogHCIrUUKnNfhoQ8fE4fNONhGo
	 IRkEdZVFPpxr+QL361IJ/wU5refv4hWnJB6mSNPD1vRfMDNovlIkNx2dEpMFDU1t5dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337946;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=jisOBsymOmWfueR91NVJcgK2g9PGVKffGZMmZe1GsZQ=;
	b=SEc4+kVbeplPmSxXnjNdNhQPjBJYaawCF7q3V0rBqT3wLRnfPggBnRJfyPe/XSyjpx3M
	 CPlUCFrOIzABudSEk83gDNVpK3suxnNF/FW4Je8r1eOPEnUlOTJw9PEggOWNckO+paOPE
	 MmMvUtWSR6ohHHiTfxYCAm7kMdCJDBY3/evhdPywF7MAapxrk/isvW6Jc7+X4qo/hxSpg
	 f8k7BzCEK53ubnnq36fqJwFDgrP0JNHUTuQb1AF6YxdCx1CqV9hXLC5FCRCbZ+fBfX6C7
	 qg2kuwyRiLD7vmdXUKtwLH9xtQM3b0TpCNTqQTHl5x/Etvzfck2XJjrLtK0z5KApE7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MkBtM9K1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aQCk4eQ1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CCA2606A32C
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 12:32:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CCA2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MkBtM9K1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aQCk4eQ1
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8sG914126544
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 12:32:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=jisOBsymOmWfueR91NVJcgK2
	g9PGVKffGZMmZe1GsZQ=; b=MkBtM9K1HN0KwcIaIOhts5wpl44vDRmZIzbpOdfN
	sOlP8dHuvCH5W5KQhbzR+Fu74qr33UAe3ieZPr6fLvwfJyhHqTc3tK1btIg1zWL6
	adqZr/8tdJvw1XJPLBta9g0ipxCcoymxkuo7YRg3xGDSM2/iVMp18ZCul9OQyxcG
	qlFqF8F+BT9FBliK4qpnzwzfDFEii72or4KZuUYVuMr3QT11L8E+M1I0mXEdzDlp
	6+6DoM6N/3VRdAX/Ir2vTVnZhwGlHLsz8g+5Rvx9HCXv9CBQuLMO3wMVTi6bN/L9
	M5VMvGpKXCD5NLL4OAqwXJGrn4R9+XIn+PM0ew4hQzOppA==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf2tdm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 12:32:25 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f03bf163d9so171553e0c.1
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 04:32:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797337944; x=1797942744; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jisOBsymOmWfueR91NVJcgK2g9PGVKffGZMmZe1GsZQ=;
        b=aQCk4eQ1DPUWt4CR4nNMJF7BjL/2rz8lyk4jtB2EO3NEIHZ/x/V/rlFKBxC4Rwc3BE
         Iukb21gly2aosFyh5b9Lt7NuXIGc7xo/pC0ZZp80eRYxwoUYJ2zjOc2JDUaKprfGJ0VD
         lPwpp/L8HmpvBORJsOn3Oz+PFGBMohH//F2VZ3YHnOmiCHjY+wXrfovp3p1IrF0v7mqf
         N7s/9N3rTRJjC4iilU9JezjQGFpHczA5/OKBUAbCKxMv2YpZZEDVVTahCSORonMvbK2/
         o2KhdfgncYJFWSzrjQDLYjwJ5aYtETAT0Jt+VSqWeYz3bqBZ36CxttZTbVwCAeY/S6LO
         LS+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337944; x=1797942744;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jisOBsymOmWfueR91NVJcgK2g9PGVKffGZMmZe1GsZQ=;
        b=RhGHIoxZvKdmTPOfZNYhFnV19LugetNisdcP05XbpUNfjXBD+yRg2EG5dx8WOsIt+4
         3wHuDm5xb3/9JfOD5MXiqF3gz+HkoSxwc8d9mDEdy04EC4PbFYDgUzkPu9U50+r50ANO
         DDo6EsztxfD042rrGHQ+OTh5ctV0Toa6lJgChA8J2ByuxG72PyaeWCd8hwrO7E3zv1OC
         et6YYFNj1dn+ZZUcQ3k7kOqrupO8ekcUybWa6/ujaKTpXA+mzrC4EdGFk45X7sLJwRJy
         ecD27r4vuw4IpykXigVtf7B4hRWCo/ejwnfYfXEgA2HQOnFNmbatgmtPl8l3a6CPW+ii
         pbag==
X-Forwarded-Encrypted: i=1; AL+hErHP3j9RIyGDfUz58g9q+M3T2/EnnV+eeQ+gv7SK+AzfZtaPy8bz8QtFYm03nlvcK7hmSws4WzGmbPI=@vger.kernel.org
X-Gm-Message-State: AB4q+uECHZ8zgQx8c5B41qmCvX5fqf2ebQx45W+B2JwIe2XeXkt57jyG
	ZH7g9SJowBbEfUMtEtiKXS3AvkbHJjhGN/ce/WSzs7Nm5JgdcSIbTKlrX2dspUic735+SnCTFNL
	ItmO5zIXNCWe3LlZ0/Zz8GIHdfN44QbZ0buPY67gvaJdTfr6eDFhuPqMKVyUWCxM=
X-Gm-Gg: AZFdTZdTUeA4f5+oGiWm+YS0RFKc85ya/nYnJmeH0o3ZueTpgslW9TcjxK3bfXiNz2r
	tUVahX76/wj7R4KPpp/qCiUHOdBh0PFgk8EL2aja9vmLkdmyD+hxS1ySt47WMtMNB6BNnW0kUrG
	fiIuo18rihPiutuFPw5PCPJqvkxAt9YH0z9HX0OHt6sGtuA2gYJZljPmLPIwc32OEhOKyqQ5wzd
	9rkzMMNRcD5uJXddJEXj1n0lw7xJ+ulZxeFZLRxVvVq07JxQKNfAM0L6AkKEZgDFo2pY3MM3AWv
	4M1XWIHhWcMxA0d2ib19iIoAOgLGPUoodA4kAzD3GuH5OX8y+NMYAa/vYeb6tJRnnYue9/k2xyk
	Ypmx7ReIb3QHbG91JpIPt1pFLAVdcEsHYb4Ra3GzDmsjktpgWe1zYbywjIS5/NTwpUc2KFqicmQ
	==
X-Received: by 2002:a05:6122:50c:b0:5c8:46e3:ec57 with SMTP id 71dfb90a1353d-5f1800a4f62mr4152241e0c.1.1797337944071;
        Tue, 15 Dec 2026 04:32:24 -0800 (PST)
X-Received: by 2002:a05:6122:50c:b0:5c8:46e3:ec57 with SMTP id 71dfb90a1353d-5f1800a4f62mr4152226e0c.1.1797337943508;
        Tue, 15 Dec 2026 04:32:23 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b17sm3695339f8f.10.2026.12.15.04.32.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:32:22 -0800 (PST)
Date: Tue, 15 Dec 2026 14:32:19 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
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
        Viresh Kumar <viresh.kumar@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <quic_wcheng@quicinc.com>, Frank Li <Frank.Li@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
        linux-mmc@vger.kernel.org
Subject: Re: [PATCH v2 02/22] soc: qcom: pd-mapper: Add support for Camano
Message-ID: <njofoi5kfadenksoiz3bfov7qjsy42fsjmxsdywivtpneilpjc@oqbbersdvuef>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-2-05cf157bf454@inferno0230.in>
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
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-2-05cf157bf454@inferno0230.in>
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b213359 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=pcp_vEgg3rxU9ewbONEA:9 a=CjuIK1q_8ugA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-GUID: mQzhB8mKTY8ZDwRu83PsIJVfv2d5-vsz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX0IyJ6FqEfIGE
 NO+eED9fh7tDOs19WEMShVnuUda0saDejwjeuf4pI2gkoGc86bO04tnhmlgCyUdSj0bXGH5/z3M
 AYGhgkP781kJ01x5RSXPKpFfVp+PEBwcj58uwK7Cwf/zSgegDEthe5QfXl3++OboxqBTcLeEB73
 IQLbIWQOYpExDpNEVCWsYHeH7LR95accVp3Do3w4KTPjVNBuK/UEGtsuRJtbRZdCQ+NAjL4kIQz
 dizBO/s4U3fPfPWzxRHO1zPcweWOmV14fXT4q2K9zFBVyZWpOd8Ctb5sfOq7L6vCwjvzL0LAUCd
 CExeJwue3KcoZNLSf8txHoROXZEIZ8hYhuozw6yvnUcPSwgCYw6qlxfjTH+scz9XFE7LtxGxfJG
 84ub0rZSggJa/aWE2PsOrPL3SRGlGidf/r1GQ5cFEdTLLeiX9qfwO1ZgrqhWN7ozrswKJuS88KP
 awWjX+sA7LsYiZxT1bQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfXxIy3CvJgQ9uB
 hGUAfotliiSNiaqwPnS+yr7qvYomz/LYpwu1TTVz02dDPjHyeNWfGPH5NXA2EweAzlKEHnuWvzo
 J0rDkzC7g5MxjJkCYIN+cesJHHQ0o04=
X-Proofpoint-ORIG-GUID: mQzhB8mKTY8ZDwRu83PsIJVfv2d5-vsz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150049

On 26-12-14 11:06:20, Aditya Choudhury wrote:
> Add support for the Qualcomm Camano SoC to the protection domain mapper.
> 
> It has the same exact protection domain configuration as SM8550 SoC,
> so reuse that.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
