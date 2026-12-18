Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586625;
	b=vbAmplq9Is+9ltyPel6AzOyF7qp9aMUciSAj2+77jGLfqYvfrdZNXmEjSIIzcNLpra71
	 To3lKdswUxbBpOodogigYnfyCM2Ggquep3zY5uxtg6jo0CyfU0PixHK43Xz9gfIHOVBjy
	 Ul7pmfZ43QHybr+c99FOosIwJ+wjrd2S85M4WfiNKNtZ3OZUtAqe6vslMgh8i9gVttSsa
	 //ZNXRZjz05kljVB70onp2PfB3HA7GzRMSR6AuUEsSI6RIvL+NnzTz4IUCLUaYfTMws8f
	 Vo0b00DlASUZ3EmEbfefnyGS1YgwZ+gGtA5KHClSOl2UZlKw4ctvedRJq2WmPA1bqJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586625;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=T3GpRC5rtyZX/04aqIsgXF+abZpc1Jcw7pdxfR+D3/g=;
	b=NZjtp0VYcSZ+V1VLxA7w/Q79nKQB6z1mZ0BThVm6SK7uldFPi7HvsW/5l2C4ABQBJ9ht
	 vEI0tdDeT4tJ/7zyG+/Gi0vv4VO/TqV6wHcmwBa4+ktpmgHvOX+VDTSgdvdeIsMp5qqEz
	 +KSoqx4YzcCBMsnrf3CDl0qovjtNP9yRbLTnq/01buOYe62iSGMwYEpeZSrn+m9/QqDxY
	 sGBGK3JQ/vLmGC6bsWlIiKU4tcZ95RDQ4HYyazgnfd9/ndNVCMQDGcvZYtTAvk86ded10
	 W8rzCNE2V2lvuksx9udA0RZpLnK8ZHn+A5VL9L3IEH2qYwKlib0G1/ewjd2m6AuHbog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jwDKh+jA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="HicwNp/R";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5B25606A32D
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 09:37:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5B25606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jwDKh+jA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HicwNp/R
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QCWY480264
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 09:37:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	T3GpRC5rtyZX/04aqIsgXF+abZpc1Jcw7pdxfR+D3/g=; b=jwDKh+jA+UCbAEkV
	pyU7LcQq5btm6cerK3XLfRaHPm6oYCGd3AjauE15x9NsGjapcBvw9EyaI6OhFfTO
	WXlOUdCnoU13sa593qsR7ubzbBer+niqAZFMNRMkp9gmlMurGJHO2Kh6emb72bmn
	L1/Vr/5rtSdJwoX8uNzYsyMoDFOf5+Y+CWT7YeDzVx1oq1CDYP8HjkjXZjmFksgB
	3AZjH8KYND8iBbHJkAmZ4PbLWmAK1uwD9QSM+ZM48O8PB/elDwLxCNuSzeUAKKs1
	tFvFloz2i4zxEq3QHSZWC7XTL3TJD7GO2O73o87v12RCQrql/3+BcvtQ3WxU+Eaa
	tHA9vQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hb07f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 09:37:03 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-56060db8da9so594801cf.0
        for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 01:37:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797586623; x=1798191423; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T3GpRC5rtyZX/04aqIsgXF+abZpc1Jcw7pdxfR+D3/g=;
        b=HicwNp/RuLdh2keTnArppfiwRDCKcBSYEgjdr1f5SgcFYGCHeWmpvs8RUz3lGZfn/n
         l0ujcmsxG4akZw1hvcn3dAEGoafEVob66DapUaJxtyW5QVKgnZzX+0lGg+ryw2SvNM/l
         CaRvKzk/uqd1URfev9R+3cFyRmpOivialvL6K7IL2KcIS/3eXdhyUe+fRfnDUBEk3BwJ
         UWkZyQoT+YKnEVPi8u17ZEaLz3JfgfaG0pj+6w+jQL+yFdi/Y1tPCQYF6brgpDq3nPbH
         ses23UvdGzKW/nO14twwvRcxiUbRp4B244gmRgNrVVkRDlWZtxb/ibodPtYALcg5UTa6
         TgMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797586623; x=1798191423;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T3GpRC5rtyZX/04aqIsgXF+abZpc1Jcw7pdxfR+D3/g=;
        b=Zo7jWWpa5U+CKoA7Cnw/gxx75TZvutin25e5exAGyrxXnMjYtDcp2XUwjAscGqtVcT
         +xYcR1U54etJsf2PbBcKbeNxmC049Riu+z8LBCIdgFfYft2P02Lz1x8i4mjwsaf8vxBZ
         LnA260LZBab0ARQzZYtuA3dkVHAs3tP8O2KvTt3px96rJOMPY5NcjuQcADcRLDacbXCy
         WhbeqC4ZzfD1cWUEI4/lJFJjrG1exeU/+A9GSCRNax01GdBA6+MacXIpNRm3F398FaRf
         4fCJRIjnbgBpzpvZZmXEyPI1MkaUBh+rsnbrEatp07m7n57T+7I0DiHIFBJt6tgNQZeN
         IO1g==
X-Forwarded-Encrypted: i=1; AL+hErFcAG7lerUCm17QCYAowLqGYxCuv6jE+lRrayjxvcp2MRikRnx+J3PzHmQ2MADIpCPZ9QfFo0cGhjk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbTldDLOZRE8ZcshE2zstkgI+Y9gu04T02sikpWHaueHWKjO0o
	JhFeJtc2mNWc9sEHGpHoORubkVTgr/MJz6Pd3z1yAj3Fs5qquUO4euGZIdRuu5BoewVa+blgb0j
	+xAMKoP7jmgvdLukIOWHtlGDrZnz4Q4DmZe3QIpiuerZzORx4mUek+n8n/tJ/Mto=
X-Gm-Gg: AZFdTZe5d02pFI2gYIgTbbS0ATA/utt59qf4YGxmx/LQEJsZOni+ZXylnoCe1OB5FK+
	XvLUM96YbqszS+ZuNrLfh2VAgiKV/b185Pke7zDXxHcqqKNRbPSGfDDfDu4jdN1lKJ1JQTIEgSy
	LkrgvrRO3v6oNQ/ZtNwAqHCkEG96O7wnU/ab1EZ6YmZA4NEb8LFOln0OIMBbbhGxaseHaRyMObD
	G8XLc82b+/KMK8KOeUrZU1msxBllBjGKIfpxy/B67yeV+yM/egVt6+FQ/8O+TwQDPhCVQlVxoEQ
	5oOBqMrHpP36qoH2KJkLyyDuhccOK3Xz4Fc52+2Tiidrr0GUxZp9SX3uvXpPJdt97qtgDV3Y6i4
	2IGUR/9/BpEhw1j77ZmxbINAEfykmwv85kr5gQD7LrS+fla6MLr2ns3bcGRtho+jSKwhOHrX04o
	Dy0PgLkQ==
X-Received: by 2002:a05:622a:1bab:b0:538:40e2:ba55 with SMTP id d75a77b69052e-560507f0b54mr103517771cf.0.1797586622907;
        Fri, 18 Dec 2026 01:37:02 -0800 (PST)
X-Received: by 2002:a05:622a:1bab:b0:538:40e2:ba55 with SMTP id d75a77b69052e-560507f0b54mr103517411cf.0.1797586622320;
        Fri, 18 Dec 2026 01:37:02 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c971a5955fsm2724180a12.27.2026.12.18.01.36.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:37:00 -0800 (PST)
Message-ID: <92a79124-8478-46dd-b023-1fc8e0daf7f1@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:36:58 +0100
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
Subject: Re: [PATCH v5 04/11] thunderbolt: Walk router subtree for
 rpm_complete
To: Chunfeng Yun <chunfeng.yun@mediatek.com>,
        Mika Westerberg <westeri@kernel.org>
Cc: Andreas Noever <andreas.noever@gmail.com>, Sven Peter <sven@kernel.org>,
        Yehezkel Bernat <YehezkelShB@gmail.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org
References: <20261218061406.2269472-1-chunfeng.yun@mediatek.com>
 <20261218061406.2269472-5-chunfeng.yun@mediatek.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218061406.2269472-5-chunfeng.yun@mediatek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOCBTYWx0ZWRfXwKIDeykqt/1y
 V4/YAqig5eL828gdSDBtsO8OGo5rbWXXrsKjaSk2mXb890/7tApbdPAaiMo77h9KjlXeVbFRgJn
 eZ4cu9H9mN50/5f7wzvJSlyhKGBgCq6vIDjCh0kHn95NWJ2sCs/zSi6tVSxCJ0GIL/QvMVAdOqI
 4CTfxI9kqMQTXl07byX0NeuKk9j8vd8u7Ku4BN2JHQIunJeVfZFfjdX5jCjjNqV/k9RQMM35W0f
 O//x2i9g4LLbopCZATS1oltow11JO4G8L+xahMw8hyQynOPGF2kxz5Cmtug/bWNRJ7shQPLEa2l
 UkuRX9Aq68LUhE3sVrjGS3+Wu4H7b7xdVdt4dg8VVPQOzft9kTfHtJfEh86vs5OtTWgK43hQHUu
 YlQNLLJQQFgrVv38g8NeL0QTtlWzXPaDz5DuHmLhnpcSMR6y4dL+u7rw4Btt3104YVU4CJIW1cX
 J3g0GDL8kThouzYFH+Q==
X-Proofpoint-ORIG-GUID: A19ynBoTS7-KYGtR7DG3JKYEMoDqKLGQ
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b24febf cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=jL7wghh38WZc512bbKEA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOCBTYWx0ZWRfX0Jp0DuN2kCgX
 Rza2r0pwRTqQnKd7pF4a68nBM80Ik1QOZyq7uk26x2GnVFSZjV7dHW84pWN4fPqVu9AtHUuezdn
 WHAaw0ZlzkwvRyuf/PbSwTDS/CL4iY8=
X-Proofpoint-GUID: A19ynBoTS7-KYGtR7DG3JKYEMoDqKLGQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180038

On 12/18/26 7:13 AM, Chunfeng Yun wrote:
> Currently, remove_unplugged_switch() in icm.c traverses all devices on
> the bus using bus_for_each_dev(&tb_bus_type, ...) to signal rpm_complete
> before calling tb_switch_remove().

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
