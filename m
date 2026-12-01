Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114324;
	b=kI+NSZOgNBlI1CNJ5TbMmTxuK31L1NO5lUC1O4/0nAiyE8jbgzNmRT7WVJeZZ7OUcGmS
	 L1rr6ZOHOzCz4xd7OF9j7UmjGtkFi5myXKuT1eCNaMZ5h4Z9Bhmo1Q7blgIFMsXrkqc7m
	 CeERPcTAvaiD+NyHectQTJL9OzdnBi8QMMmhSTyn0v8PBYtgvXU/92v/cY87Kb9/VBFrr
	 0E/v5/6nrPMqpqPy6o1f58YGbL7GoaeWDrAtw0Hm2FRbbkmKmiDV+5U0PILiOr1ftmtwI
	 jMvjUkUfPozBAJK5xtD5C7O9xYNb9SAIJ0Ao3iPpqhesYevfk9gcAhzsGbYiRWfQoRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114324;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=47hMYsNdadB2YI4XITQAuo8WZw1zBKmlryyD/fcWuHM=;
	b=3qjSmQmvWTzO71do/yegHURitoI98DZ9EAPaGK+iUVrXLmhI3W7PLpB4dZaUJAxg13LL
	 tS/QlUsQQQygnFVkmhz9+I/9xLvFptfTj0qHxGiIm4DNieg3a5NLqpiSjdM8IJpywZYyw
	 OO2SY2K21HX2j+hpgGJha46bYDpJRlai/1fC9Jd8X8VJD08n2dryNBZeNozfIevYYnAhV
	 5v3dskF5XFFi/PUN/GoOPrs1iBgGoLOSAk5NqvrkFnFaeKEJWuxGJSRuclseh9uum1C7F
	 x845ti/u/Z/o7kf0GABDW2Cl+HlSieYhv99Z/Bwt4AzJSHPYIKU8Xm0kTZJxJ40DyWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hGRGC3Ok;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CRfwrpJr;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3ED2606A320
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 08:38:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3ED2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hGRGC3Ok;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CRfwrpJr
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B16nZoN1232591
	for <linux-usb@vger.kernel.org>; Tue, 1 Dec 2026 08:38:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	47hMYsNdadB2YI4XITQAuo8WZw1zBKmlryyD/fcWuHM=; b=hGRGC3OkI6jaG5KT
	/jWIXuowvY5OkB4ifLmhODhLOw2S5c7Vpaos/bf+O496+qoMCjfuLclLxy80ajgg
	FshD4nF3WvVP4xXN4IRV2ymQIpSq0sw9nm7nGCXmtjWW4U+qKJzYDGa509hw7/sQ
	4M057Z5QoXf33UujhIr3JySU3SZifDgacWA1fN7SfxSg0UjhoxSRbew4wrJNHRQV
	bk3avdNOH7MH9LGqHzizYHGwuwD7Nk3pDeST8Q29apnkXGBroYR7SKdA0qGmR9HI
	41pRRgZ9f/2CLKZxMF/9nLzsQCRnyXgRaMUfK1y4DPrXv07bDjYn9PGxd2roSQ6u
	YOP/Pg==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadgegn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 01 Dec 2026 08:38:42 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-91f2f304414so5449026d6.2
        for <linux-usb@vger.kernel.org>; Tue, 01 Dec 2026 00:38:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796114322; x=1796719122; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=47hMYsNdadB2YI4XITQAuo8WZw1zBKmlryyD/fcWuHM=;
        b=CRfwrpJrQrbPaymtBwUSYcGKAtYifkwwavq4P/61jApUP4tIxuNj0DOqiybsUrC0nB
         KxYwDsyBa1aRouyMBEGbsnAqBV+x0ClRombR/UJvBTKnkd98ONJPaEcac52fbkdewnAn
         AnlL9nW/kq/LODu48kKDgd682Q8xaAMEWFziauQhBqIYjfABYVVaVdHiOG1h6POcfHVm
         uQTNbWwqY7GDSUppTcf33fM/XVwk0ufwwsP+QQ2rCO9PDF17m368qYYzGIM7/unkQFlY
         fvk6MVfeEY5bbGgtVJJ+P9IjEyCHhny1mKw80I0wVTitClA2UTxyQm3h9OPX9xzCWvAG
         yUCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114322; x=1796719122;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=47hMYsNdadB2YI4XITQAuo8WZw1zBKmlryyD/fcWuHM=;
        b=FD9aSGChkjwNakYjP4IDPHu/1jCmG1gGW4DO9w46LBdLA6z01sUDrFpIlNEL9I2MsY
         HeZoX+QJf4QFqVWVxgVm1KqdHa7D62NqYA8IIAoBewGvYxkMzDFPlTlNJgUOq+1h6vsn
         tIz6e3Insfx/EdtMuSEHOghGyRvcfMsDmdh9Hyv9tPWo0Xw/4LOyo/XkHA92LFfpLXhb
         TcMvmjSsFvXQKdA+VsYisyyJ8EvxrpFrSAmWTaHs4mmb0sF0UhkteUEK45XQSJSJvwjN
         zaL5Glu6DWQiPKS927XdxQ4WS6RLkwuGM9IVGW0b6/E+dn5PAnhz/AbPd63kpTkbVrNI
         CUDg==
X-Forwarded-Encrypted: i=1; AL+hErErsWnoKbYFN+WcCHS19at8ll0/sgx9n3gpqn2M+qHWfrDQzaANsGRwsTgBWuKCsa5sIA8ss4gTtv4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8WwSkX7V2UJz/FBSrxbkRWmkkxXRtLYcpme3QuoJ2fEodjnFy8
	y38v+ia7euJNlucv7pTODroy9aBADiI1725pcMCHU8fWXkSpkohmdhHKhFCmp27DvXHOtv97wqP
	xmpA+ukr6YKWLWrQ2afRhKHRp2KRgWJ7r+J4+20phw/KA+MWGeCEaOCuG/u0f9BU=
X-Gm-Gg: AZFdTZcYgvBv1mRK/29Nf7MsIHDLTNig086C7hxeN9q252uZz94lp3CdkaZj1dn8CN9
	9ln101JSWtwGp0Jcx0bmiHryD5N1x/C9u67/cC9Zbm/WoIecaMa+Jhu4hQMVFIRvsFvmV7nvD43
	gNbwb+4tsetFzGJwBR7Gzye4N1h6vxEBaZ6G4xMvzRnu5TPY7Gl3HX+yl880HGRI8RvMSs2SBxr
	xPseBtLpIPeJ6gbed1QCZYqZJpukNzOD6DN3QjYsK24iHGfp5e59p4UUva8WkiasY2K0fKhMFN2
	sqycHmvjbFAj6Izt7W8zIC3/lojb69tAC6CDSCzROsyw1iSdaSpkfQshgOsLBZe65A2QPiWlhpe
	IJiLSiRR4pzp+YZpT8HyPpn0gO9Jfc7BH617qjHVQyF/pCD4Mr8WRRcmjIUCifAU4xiEy/g==
X-Received: by 2002:a05:6214:4a02:b0:921:38fb:3be7 with SMTP id 6a1803df08f44-92138fb3e07mr820896136d6.2.1796114321969;
        Tue, 01 Dec 2026 00:38:41 -0800 (PST)
X-Received: by 2002:a05:6214:4a02:b0:921:38fb:3be7 with SMTP id 6a1803df08f44-92138fb3e07mr820895746d6.2.1796114321445;
        Tue, 01 Dec 2026 00:38:41 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8db37sm1231078366b.35.2026.12.01.00.38.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 00:38:38 -0800 (PST)
Message-ID: <02068948-17b4-4e1d-9ed5-fb29ac311604@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 09:38:37 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: qcs6490-rb3gen2: Fix GL3590 USB hub
 port numbers
To: Chen-Yu Tsai <wenst@chromium.org>, Bjorn Andersson
 <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Neil Armstrong <neil.armstrong@linaro.org>, linux-usb@vger.kernel.org,
        stable@vger.kernel.org
References: <20261130113021.611298-1-wenst@chromium.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130113021.611298-1-wenst@chromium.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: jOgKvZ8zYCKOGnGHlNqoxE7JN7-1he9G
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNCBTYWx0ZWRfX7nf/lOeIdWYn
 UG5rFxytgHBkAabn9ogo3zG5HXcmvfJCPRNn/wxi1KUDuEfZfXmi0B1QKYFX2FtsV0tA9Q15rJw
 NZDOxdmXKt4vuOdNxnN5S38zIqM1oFRNL7MSCf5bD6L4itKFSxtnlRfGU+MuHW2MBZHzEG6eoIb
 Kh9uSDDzOIsFqxZQ7YV7n9k0yh4pmmP6WOCQBEzTq5sg+3vkEXfDqNfLOhI0jewm+5TxhicJ2hc
 wT8iGPnFq4zcXDOcsXB89ih97x1P6FUcURVUaeR8dNhZA5IpciWUBaMfypqHtEURM5bHpio8ukU
 cenCt0754mSAYYanz6zWy8Wk1+YkZmzD9k7KOmYLcIjQf99zQNsFhsaZgFY73H8DjMESThcYq/i
 5hABRRXutzsIBsS2pfCW1atRla+8EMwUj50P+Vs9OMM0d55/WHOSh3+9Ng6WXkmtGc9Or8aJKR+
 ii3Jv1DMrCz88BhrDCg==
X-Proofpoint-ORIG-GUID: jOgKvZ8zYCKOGnGHlNqoxE7JN7-1he9G
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNCBTYWx0ZWRfXxsM/HyU2b0eW
 sWnbRz3cnTaA1a5reygpDFO82VgFCnESh1hOWtpOQrcGN5GATpngp8VYwS5AsaQlZhEvkRcOecW
 DlCGehSyE0iMSGd3kWaQqrjjVHukywA=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0e8792 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=DcLTWjWQx9K5Cgq2sV4A:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010034

On 11/30/26 12:30 PM, Chen-Yu Tsai wrote:
> Per the USB device DT binding (usb-device.yaml), the reg property of a
> child node under a USB host controller specifies the host-controller
> port number to which the device is attached. On an xHCI controller,
> ports are numbered 1..MaxPorts across both USB 3.0 and USB 2.0
> protocols.

Thanks!

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
