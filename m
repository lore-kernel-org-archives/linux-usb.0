Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337980;
	b=3qml8Wg8rFaGsqNsh9SsIVRE2mf5NV0yEaVFRzuk4MGZWLdiIuMV9B8vaCUzKtwPn77k
	 L6hnwtVb+gd+tUCobOWUtgAdtP70WeBWAzOFBGdNy7kBE5yHfBvfj9SnF/u31quS+ORSu
	 N7vDc6MqHpIGnKPL+ffAdFGhvl1/ojbx2N5QUJoUFKNMyRbSlc+QRbsmzorknh6MzdrNI
	 U+4vjyM4quRdvPez/as+uQ30RVScXoqifVblYT7GH1Au5bTzjjwBwvguRs2rvMtc1U413
	 0sGRb24WpTXTKE5zHD5f+tGn1T2RXeVKR/6Enak3OQXbgIBZL86pRPR4DHEQYEvMEfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337980;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+O8fHpVASKETdW7FIUqRngjLgFYD6K/LjrtATzwU24g=;
	b=bOl6HR2eogqFh6/4fZZy2gAgt3/qS5FvlsxgDrO1V2EqkuZq81IIHdBJbu8UzjP/GUk+
	 vBy4+mcDeOJwNA0X02xARZ6sc1cgZyFxefjqK8YaREPumiNDPAgjTkqXS4bxme5HcuxlC
	 M6OOnb9vxx51rPo5+KlP+H1pQ+jh4Qkyo+GNVu/VjUMYhRiwfwDVjjQImD2NiVBx99+2W
	 BASbnB3Z5x89y2HJWc1Lm72d3Xu6QXI9A2NGBq5yXqrVtymcnGrwVd1InYn1Fe86+YrYU
	 KAvxohEJisRUEUzqqRDHnkxZpP2vRPWjsNNmSg2faK3EUnOoRqb/gc54aM9JrCnZmhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="H23YTIR/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MQT3Q0Tq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78A0F606A31F
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 12:32:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78A0F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H23YTIR/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MQT3Q0Tq
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF99EYx4125741
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 12:32:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=+O8fHpVASKETdW7FIUqRngjL
	gFYD6K/LjrtATzwU24g=; b=H23YTIR/AzLel2hHTrmIpVEs9HGo+FPlnJv5cWip
	mg5Xia53RBFGIR23sdYDzhGnATdZT/XB9ThQ/6w+tOTwX81ALtSjzrA0tWls7s7n
	gDArSF6JwlrguP8jY3bWzeI6WuYz8L0oNI/aT/IezKDcpe1LA11DatR0ZElOMk5D
	2q4WkWKejUfTz0nPIExw7CBglQsmAbW8zuJ89lzZaey0QhDxNQGEGUXueCv+eWlC
	CDB17qAzSsNTkXiMkS3GBF8axsbhau7ycapFcGKnXdlkCdow/FrBHwQwSsrODp14
	ImguY1q1XtbDPjE7uamZqVmHebvrkRv6CgKLSIU3Ewnspg==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf2tfs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 12:32:58 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7cc36b97a77so95429137.0
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 04:32:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797337978; x=1797942778; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+O8fHpVASKETdW7FIUqRngjLgFYD6K/LjrtATzwU24g=;
        b=MQT3Q0TqGqypxYEdXjUWXyzHTjNp6mCveDgkMEpjI7vMWzY7xrO2yss+nX/yshviMe
         RrnMRc8oTtAlKfOFm2vAd2lM4Q6D2Czcz/4tSFsvhYi7NLSaM8GWKjluOo16JJIWCZVN
         /flif5UvGw7lrb8YPLq7Wrj8kPLoC7s5TEpnzTryyrp6LkQyKbYBEzYng2omW77uK7sF
         kJul2+tyHTpZN3Mr9n+pFHN4VJSs5Fg+nP2+ZAYqTFfW/J7XiKmOmtjm65ODrpW3IU1r
         Qs/CkB8IQS1jSDmn+gq2KSixNvxrW6J9+UuUG3mtr5QnCRsO9oLZ590m+ozSiyUpQ3w2
         8PHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337978; x=1797942778;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+O8fHpVASKETdW7FIUqRngjLgFYD6K/LjrtATzwU24g=;
        b=klg4ZcNlCH6E37CtiVpIKYFJFpM7n9Gn4LCMkHI7TSrKA0PqZZ+YI5GPvN+vS8y1zy
         DgSDGS79qJodfx5wIsinc8tM9w9zgNKg9X8VL0OmxoGt/adT1TBWEApVH4z+PsFoaFUY
         IXCYvnnJxi1N1RTduenPRyq0NAU23e3l8C/CbUa8gE2FOzAP8qeoty7ewE3lj0FZxGeL
         gfak3hmqfiL9kCxJoYEjKyJTzmzeM71glzbd+/pKWDGjcLOo/m96qaZB5FyBZ8utyIcx
         6jQXoW5NESgxUTm/zx5X1WWRQWujD9ByyPEq2D6rBgQj5U+C6qWZLWh/iJh1nutYWDkd
         JfWw==
X-Forwarded-Encrypted: i=1; AL+hErH/oZAltD7F2/2XWB6pPcUogtVux/SyOGOrfA83hJ+yPE9jbue9FMKJTZ8ycyVoBQt8mlrt4Mq2+ic=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqa50AU+A22lIH1VWBdRPQRJhQ3EVNRdVzhf2nMte3L6hf5mD5
	0OYEhTIzxXMl0wAqSIfNNPyGiZL2GnvTdDWIhQaQg+SPuPYj8ai9i7FKvfwNeMv4fTQIVFTBdzk
	i7HieUk7CDtEmDbWUochkcT7fvYd/p1AHtOlhV04zlzlniVGWrP3M5Te/Ya+tEXc=
X-Gm-Gg: AZFdTZdoKW969kgSXLQLxeptbZ7tnnfizU7mZkJQT0Y9djNBr33QoH709Ju9uFZy8Br
	QefB5Tm0o+bok1bFKw5vXsYqgqLFyjpOCj+G7NpJEuAXyq8CG+/dsS48TbqJeZd80knP6mnzuTY
	6VLZceH4TuKH6wISSEThhWgtsVqqO97x3KNbJ04aA6JlcrvKK7OVOiV8OFRVZbL9Oy8cY+OUslB
	3GXWXQpRLAx9mwJWZ88nzBeqi+JnggQEyy3VRZsn14QnP9cULALR0toxciB0fuDTzWrRia85sps
	J4YA5CgAo3huEoxsScOQknUzRl3SYCe6jxavjlPBrwQm0aQ8Jl+AQILZUXTWNmsx4An3bEVAJqO
	nNP708iI9bZqFZu0li5gMGEJQjZm6c4JDBXLGi/+OfQewQP4mcEmTqfj8J7UvWkDieXqRkqNIvA
	==
X-Received: by 2002:a05:6102:578c:b0:7cc:95ed:3147 with SMTP id ada2fe7eead31-7db8e181b37mr4454334137.34.1797337977751;
        Tue, 15 Dec 2026 04:32:57 -0800 (PST)
X-Received: by 2002:a05:6102:578c:b0:7cc:95ed:3147 with SMTP id ada2fe7eead31-7db8e181b37mr4454323137.34.1797337977181;
        Tue, 15 Dec 2026 04:32:57 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e8f5815sm3299426f8f.24.2026.12.15.04.32.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:32:56 -0800 (PST)
Date: Tue, 15 Dec 2026 14:32:54 +0200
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
Subject: Re: [PATCH v2 01/22] soc: qcom: socinfo: Add SoC ID for SM7550
Message-ID: <gknv6okhmi5cxkaghinwfzbqhhp3q4zob6vxjskm23c2qgutpl@3d3zn5uksqau>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-1-05cf157bf454@inferno0230.in>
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
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-1-05cf157bf454@inferno0230.in>
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b21337a cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=e_63XvbMukAsnnsCD6UA:9 a=CjuIK1q_8ugA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-GUID: NvgtgziyuTvxwKT_ET35Uv5CJNAriP_d
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfXzEyZQXJvpfYx
 mO0sc+/az7AYE/l3xYNplucvJJPXm3fDHz14Ze0/oAaV40VXW8W0zZzrSW7ykvtTLETR2/X471M
 HBxKHbTFrcaIJPAbnj0NF/KGyP70/uefUrdU2OnmisPKHZ2PIRfQb5x1EEKAJ4E9jsTNn3f3iFh
 fRRezVSveBoPE8jA21XtAa5dskVXSYkjKXyG10NsSbQSl/xISSUH2XsnoMjFMVV0k6pRBgLqJsk
 k9VaIVYWli5vOCXbwYpovm2JXKg1r4XHZTmrzergG3oijosoCoBey4CztEvkj1WO9f3SUgV69uF
 petZXghRASBo3LGNnZg4H/vTcdc5+1NaLDtPqTiYNOYQGzuyPCKs1UdJYFIHRbEVoZvbg4GDBYG
 aBsrOKCf3RB9G6mD1RWd/rx9FlzyqI+9KZIVXWyHGriNRffeOH0wxXbH1XvAArmarvbYQDqt/Hi
 10w8y0sKinQqgj8aStw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX3tAIxQP1HrqI
 OndVjAjPAVT8lsoUEorjci6AlHblYXl3wdCeRIPN0+vyVL/GNGWYSwFsKQoAlbXMRc0WvBabMqc
 8IbvwLNlwHTB9ZEkq5lmt0oXh2POIHk=
X-Proofpoint-ORIG-GUID: NvgtgziyuTvxwKT_ET35Uv5CJNAriP_d
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150049

On 26-12-14 11:06:19, Aditya Choudhury wrote:
> Add SoC ID for Qualcomm SM7550 which represents the Camano platform.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
