Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600062;
	b=U2jruzwEVMgi0pL6J7bAaio/egjGL6bhNu8lhe0yChRRbOBtUFvBs1Dv2IQ6+PqOlPhj
	 nDQNiMfeAOiMXFN//P+WmaGJKib/MWnUoIp4VGRrH/fCqGmv0LOakjzfEYVT/hJC2mEwK
	 mUBUVjZNiTIsutoFBhtSPLtV1rftUpkJKyDI0CL4x8ePyh+dnqtzdlGuNJxZjkn94GTt5
	 3n/57AjXTLuMcm/pcqrLXW6VYOL7Fcqa3Ic5hrFPDApDskJyHGAe/sp759mtOg82ZCEAr
	 8YfdD6ac+bzZcIxvIvqlZhV1GKJ3aZWwWu/fz9SOaJey+1+psJlB/hUHMY6MswodCgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600062;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uoGMYMW1hkGBWDgTYFrEByOkwfI5GbTTrQ2BSHLOAv0=;
	b=A1z5UdAed/FearUaHddGGHm39QNrj2eEL8glL21lOgv1qSOZItUFgbIAdExYg/NBeRtW
	 JSOPZtW549cO/dWmi/ChJTJUFklSCUQEEO+nKqBxmqX8eQn4ynEceKmLAspsAQhC2Ixiy
	 UqsuommDkk6i3n+59EAkLl2Dbgn4G8CaMEguHrvKupvVRLPcIaXZFxxgVFJjWFkYW5DRV
	 MZr4stBk/Wo9RSFgy9wIcB8DM3s/AVtyhyr1eC8Zt4dr4vRh+FPuDauTOHAqUXYPBRbCL
	 ZnXnwi+FCd00K/y4ue/X0c7AJcr4OV2t34h8KDoNJ/JPzBvNXneVjr3cBhbePYLaMoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p2PlX+Ve;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cARHhT+x;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11B35606A680
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 13:21:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11B35606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p2PlX+Ve;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cARHhT+x
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfkXO3727298
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 13:21:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uoGMYMW1hkGBWDgTYFrEByOkwfI5GbTTrQ2BSHLOAv0=; b=p2PlX+VeIaqGn4YX
	/6QsyPCMX7Sj4LmJJawSLvUImVC49CJ3NyFV7nuLJEINBUjWqj14Q33ZdyDX/RBF
	Ak3yu4N7PzcM+71jYB6GwN8D8EjD6SsKZ8I5JNcqLKHahp3o659mt61XTKcdvwk+
	APfpy4TTIXcEUfKndLFSOJlU4rDdJvuvL7Ae28ZHowG0FYIGCbVfzDCXdxUWrGFV
	bK5fXJPLq2C1YUJ7PZtGSqtdN2zk0KU+QX7ezVQhawwhPboA9xj+0UoMfgjAfusV
	cZoZsS/3O7D13xHT0CHXSFkO+v5qDBGkVNWYZ4w+xcKVT8vlcvHylRrjMCf3mmQY
	J/kJ+w==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea9mmm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 13:21:01 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f1a52f8cd1so101635e0c.0
        for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 05:21:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797600060; x=1798204860; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uoGMYMW1hkGBWDgTYFrEByOkwfI5GbTTrQ2BSHLOAv0=;
        b=cARHhT+xblkLHG0slkR+eSkHnHbVND84n7WcLBo+Jcte7GJiCBupmxXek92kYVPCx8
         96/K6T53Y5nxtrNFkfIsPHW/KnX7vGi1f/hrjH6Suo47Wlyt4t5XRf0wrNISEZIDc4SZ
         xwTuUSJoB0bipoBD3gvQHH+F0+v/yAKQfFsVclsRQFyz1yAjJWyop7XNFKHqlel+1qh+
         IcnN89kO0SBbHSMA4EpYdzInCZbnOOa+vxReskLV590J8jTASNOwh599snMW8usLYO+q
         CcKUIu73iJl4O5a1qZlDxUkMGeYlzcVQDedH9Hq0KDFHXZn0rtPjlgqdhFb0lQ+f79L8
         1/XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600060; x=1798204860;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uoGMYMW1hkGBWDgTYFrEByOkwfI5GbTTrQ2BSHLOAv0=;
        b=EU8KzJU6tZizjRFY1AWxof4pGHuP9WI31gF+Yq3MIt9/voAOgY+8YoZujUN78GCxDL
         LVFlnTfnXtexvdYvYT9wVoR7/+8on9mFsNqdMcouWua4FAuJ7YupM9eIh5AWf3VGMtjP
         FGhN2iq4ITbbmP3XKOZNHDqOVkrGBjgEzeMlsFfKV6Ylha4yvjETUzxcRNYfrd4cxOlD
         7gCnnbRn3KDX/fKKwe0+AFtN4+Dg9dXAk2omx/+MPMQ7CPgFA5k3ObgEKIHhe/iGNlZe
         ag+1/xlpyM4TPVRRy8+jHzmTKNiyw81GvhAqqgcBzQrDfkoKv2MjQV1TlkzgGg+TGj5N
         e4WA==
X-Forwarded-Encrypted: i=1; AL+hErEfdNl0MKlP2ohiXAeXPW1LehG00dUcDrjYqzQ6+Cc/g/9qVPVaANSW8H68SSHd2jkxiiOkjL6qBjQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uExDPnnosOCV35E/ORdGAgfIFDAKycgxxN4ifxkuaUn0kyLiYyf
	GImZGj35XDQyBvbwI52rV5xn0ZBxQF+MLeVW4cIa5PrF6ht/ZeWFWa+ur4e8ZWKFttuk+sa3lOg
	ExBjCrzn5TMgY3n6MAiQ3vKi7fMTaS8tryp9YqNtl2HKHMUSm10V7DR4BQdaxr1A=
X-Gm-Gg: AZFdTZfyvRgOt0rC5Yr5wIjnpKV4klnwZBWdmDc86C0wNo59cmkrRLL4bAABkeOgJAz
	gaCN06RekQCLpsoIjzFfzMD+J8eisut9+CM6vigqfQDmM5ZLGWkMoXERwe6Ft6b9vydYATN8Nzv
	KPvSA26h0uzJtDavonaTe9eY9B0GPIy5+O9JWouEzUnizScedzMts3wcXtuexxcxTsRJTtOR1IS
	eIk5PnvmEQZySWN+Hgejo+WGjf+XwvxsomwbvZ5l1SPBR2LZepMMQzmT1eS7nWHKQj8Uwo4xpW4
	PRzcCdJIyO5NGBrVMPPMJadVfQ6Er8kOtqgnByo8HqaRASMftWfdsFYTi5qFDubGB85XxWCXO+I
	f1In8vwuwEnplq/3ca7GFrlYw2O6sBI4TQeocN1NwU+J2bPRMgcg587kVt6LOXQ7TUtPRBCQDax
	24ZCq+Ww==
X-Received: by 2002:a05:6122:e004:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f1bfb8ed05mr2786880e0c.5.1797600060211;
        Fri, 18 Dec 2026 05:21:00 -0800 (PST)
X-Received: by 2002:a05:6122:e004:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f1bfb8ed05mr2786860e0c.5.1797600059679;
        Fri, 18 Dec 2026 05:20:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cadeb9sm267971466b.7.2026.12.18.05.20.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:20:58 -0800 (PST)
Message-ID: <b44270da-035a-4ac3-b589-ffc420f2c682@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 14:20:53 +0100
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
Subject: Re: [PATCH v3 23/23] arm64: dts: qcom: Add OnePlus Nord CE 4
To: Aditya Choudhury <mail@inferno0230.in>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Srinivas Kandagatla
 <srini@kernel.org>,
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
        Krzysztof Kozlowski
 <krzk@kernel.org>,
        Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
        linux-mmc@vger.kernel.org
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <20261218-sm7550-soc-id-v1-v3-23-33971f121835@inferno0230.in>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-23-33971f121835@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MyBTYWx0ZWRfX+Axj1AwBKihB
 Ld3dly0to/GmEldUZAXMQTghgRLh4jW2FjyPNe/vYF0TRKexzydg8d0XkjnT1S0IzCR3jo7dqVA
 /ETNh5Ox9EhRNLoMZyHMMlCn3ZV2/h0k0y6mjO83QbK0jiFToMfiP0t3Xt/mE//L07SnWvrlThX
 rPg+vXqPdkm89IEqA2/LKJHictxZtw95qmOekK7zH8ue7OAYEvBNz27kU2k2DEl9Jmem13C3TJL
 E63wf5sy/spMe/CC9VRLqhxu8LsAySv3GKMBfjLDr3eS7aouB/dMM9/B+wx2CigJg3PuKq2R1xl
 208McHhZMomEl3z4jv20sV4pcr0y/SkToD124VlwwwTDai4ob0Th8ZcxNXOrL/b7HtKwydna6V2
 o4en91XJwXYJ/rE0cWOFqpl7zT2982f/VxbHY5ssMWfhBSWr8lvy2Gzzib3UwlGEPikIWWmtqJI
 C5mYjfP2LTVmie6Rr9A==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b25333d cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=nBubgT0UH4RciWPBCZAA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-ORIG-GUID: cvCScGT-WWXI60U4Q4nZ03z-slhY4mWz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MyBTYWx0ZWRfX1YZIjOefm1Q4
 Ltq4WJC6ctTTSJ4niNuYL3ignEYKIF6LIre1bN4I+pVIJtN6b4JfsPfYiT0TOXcW6hefNPQ+0Gi
 stEmgpAtKXgxFmiPzU9OEOTaSBmDY8s=
X-Proofpoint-GUID: cvCScGT-WWXI60U4Q4nZ03z-slhY4mWz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180053

On 12/18/26 1:25 PM, Aditya Choudhury wrote:
> Add a devicetree for the OnePlus Nord CE 4 (CPH2613, codename benz)
> smartphone, which is based on the Camano/SM7550 SoC.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
