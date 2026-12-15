Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360123;
	b=ROmktRGlPIkkSgTVr6UkN9ieZVvXpxlAWJwfubQw0klBN99xQYCoQvPn1xfpDwI9dZza
	 7UoHqFs7lR8BEjHXwraDYxy6jc3otEMt4guGNmapp0gbkO1s9+nmkkPDQK+Dw8cpn23zA
	 1ejavyPxCuJ38cdvhmApDv1NX0t7MZuB2UZ1Jgo981ol6rQsoGml3uipWK9xHPSX0sN9a
	 fOWyxMyF5HvUNXkuKevkVoZ1fmI6k/ekuOGf9/TcHmhneQdhaNMGMmYkdyikszvarDEsw
	 YXZWAYAhKWjA15KoXOujJynMQfyZRGxoGS8FB5LbAmw/ICjCZXsijNE4kIM68k+6ioA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360123;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bfXF1xB/02EqIfXeMiuhHBxZ6oNng22pi+FALHzePyQ=;
	b=JZRKQ6RRS4scIJevSjwzzaqx6sMvoN6mm9yZk/6rC/wOM5PHFU9WefB3EMQgRvjN+XxH
	 CUJTb6WWUhZXkbFzTHVRB6JT+Kij+dLdmLef+zU+RoP9V+wMPPCO6ozdDrJi4nYs6xFaj
	 3GWwnJxRv/SpVxJq1wzkNM7jTjmBho6vsjoJWZYB65jVgOMNjcXXTtX1MUM1FgTEyjfv1
	 ryLfwhuGPR9+WwsQimurQvln32NSdGq/YiuFfQs7NYV/ARfJwkVRlJS4Iks68kEOuhDee
	 iMU7zBl9GctzrnNckWkppDtuBB4AY8x+OULi0/17Wb0KoD8Gfr5qdMAGtmPjs5k9ROQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lfFABHdq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=azzoK3Fv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9466A606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 18:42:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9466A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lfFABHdq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=azzoK3Fv
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwMQu4031804
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 18:42:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=bfXF1xB/02EqIfXeMiuhHBxZ
	6oNng22pi+FALHzePyQ=; b=lfFABHdqobdXeXmzsRd6/NpFOEP4TLdlqOwcoAZK
	qCRrT0PdxMq1sQcRdHpN9v2uIoqBqY1qHV7+JURHJaMV8G40V7XhZXeVsKcX7DYB
	H730SzIoTeIcy+C3906wbEIOqUqINylWhs5ee5ff1vxKYnBZzj+ut7MptXKYTo1G
	YioPyv34bFsQp1qwmAjNjqwdoFlaX5TNDUFnVNrdgqOMxqBH/vK09OzlzSDPQOT1
	62y8jxR1G3Fs9SppRkSsme9ReaEZ7dJKJ2YV2rhMJ9cM1cjelN8o8Uy1SMzi0pBz
	+kiGOlLa7FcHvNltzIkKciN0eV8LtrzN07kbTXKaXTkkeA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjabycg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 18:42:01 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-560292e4c75so20233721cf.3
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 10:42:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360121; x=1797964921; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bfXF1xB/02EqIfXeMiuhHBxZ6oNng22pi+FALHzePyQ=;
        b=azzoK3FvucsADIjLjROHnet5AiRqKJjteC1F4ruiGcNRVkJ/x1ss0bXVo1dzp5ksza
         nPiU7EbxJV26JIsJ3IfttfRfnvAfY9WwbrgBVKLknt5oTlajKyc3iRGvDewpda5ZuRhU
         Vp5V8IlScB52s3iFqNflXY+IvGbSMK4mw+MYp+0oRre86gHL+Npo7Oj8xTvS3MCT2Wib
         nW26FdNTfzROfR8IePsTbAj7mmiNwrGm0Ta/ED50PVCo+pcAFlLM8w19Yz+CHga91xNk
         FA9AQd/DF65UmWlQGbIVlnZ/AV+PBD9BHVWatRsWK7u5yqwOQWLnGDTsaEaUQh+/ob9f
         EEbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360121; x=1797964921;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bfXF1xB/02EqIfXeMiuhHBxZ6oNng22pi+FALHzePyQ=;
        b=1we0mitnkUwjNLG8tTw8ZEpaZhYIpju37jpCIB/SGCikrviVgyUEPHZQYaGgZUpW/3
         /GoxLZ2iEVX6pzB1G+eTX/TkUnA01NyGXME9JKhwKE9egyQ1BRSsFvBDP2buX/aUHEDk
         BL4NWOO+PX+wjlAAAVwh9NKg4TPoKkac/z0aLLIw5VZ79RGN6Jdrl/VBPdtyoqZ116tC
         YA0Rl+lubUDsMz0WAiB6mXvm3YUhiqe72qnj94eXCZ9t4j95a1keCcE/NQ2NOQ/AXzpA
         3EYLoT3DeVIr2R3A6FOsYzUClvP9eZdWKTtPlXyi8CqHluN6ORYM7w6bG0A0a1FIAFXY
         /jXg==
X-Forwarded-Encrypted: i=1; AL+hErFyHoj6dT3RZTgLkxI63w3dt9+e7bzVUiLYBliZQmQoU9AAyEqtwgy7OZW+Z0AzACTG4WNFNIxGTzQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbb8uNUAkk3W4P3Kax0BWJNDwHnOM19iK35dqoYT3r6Hgo1zUL
	2hsXyLVYwqxsoY9PqeuptfQ6QD4HYbdzrwm7z2e3m3lpv0P31hKC9snxAdA46HpkQA6ifEohOY1
	f7JmYWE3/N0QOufsv9UdH6txeL2boCPehLicLDPtnKuAwjZdTQcKs3LDWdEtp3/8=
X-Gm-Gg: AZFdTZfVb+r/Ywr5sVK7fURF3k2y2NAdiSGI/TFzy7p62QDPEACTbsx9mZC1UsTjYuD
	BQ54Vr4ZT4T8/mdpxUwEKI6SflIfC+xpLbjtByRHhiWKgtjtUSY2hyXsmebNeXhPTNVOWQlPmdY
	07C7b829lSjwcJBW86c4G2LFXe7BbEzKnKoa9sKS9Z8hv69jzHKDD3KjMQPDChGHiu2pxjOLu4L
	bCvb42lw3gCHcFvz6Ovxr58V5T3k0J3N7iKro98acxoXFLB2LOG2CkXBigjB16G0yzdRz1WBPhO
	xdYL5F7lpL1nXBT7iDUq7YZNpcP1VuSLjmXJ3a02nu+N/xEaIYVqykkkgfpt2aBZn9yOMw4tH3m
	a7fC2rMjCcI0pAJPadBBCHBp/V0tLG5OHKPyTjJjhksVTQuzI3hUv+I0OLCFPxOKKvWqc9TbyUy
	faUXVjfwgUg9z408UjxbcQqqTmYpVJAQuWxqiY5Vtlx7yqVDKcs+ayfBIhFRWHAOBvjeOeYY1p
X-Received: by 2002:a05:622b:183:b0:55c:5ebd:881e with SMTP id d75a77b69052e-5603dd8d500mr3080291cf.21.1797360118578;
        Tue, 15 Dec 2026 10:41:58 -0800 (PST)
X-Received: by 2002:a05:622b:183:b0:55c:5ebd:881e with SMTP id d75a77b69052e-5603dd8d500mr3079591cf.21.1797360117368;
        Tue, 15 Dec 2026 10:41:57 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm640091e87.78.2026.12.15.10.41.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:41:56 -0800 (PST)
Date: Tue, 15 Dec 2026 20:41:54 +0200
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
Subject: Re: [PATCH 06/10] usb: chipidea: msm: keep the glue device
 runtime-active
Message-ID: <7wrms5nfqbelrtldn2gl4gpuwymqbjhsffqaauzjocudks5l45@kakews54knbk>
References: <20260810-msm8974-usb-hsic-v1-0-e5f93ea76ffa@oss.qualcomm.com>
 <20260810-msm8974-usb-hsic-v1-6-e5f93ea76ffa@oss.qualcomm.com>
 <c72378dd-edde-49c9-833f-d107f6573989@oss.qualcomm.com>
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
In-Reply-To: <c72378dd-edde-49c9-833f-d107f6573989@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX5+Povq8UsHLd
 lS+dZavX5CC9WOgEvMWGnVLoExksmqvmgwDI87Grcij2ckWG33zBiEtCgzEThx+p3SQlxFfvHo1
 luYIzgAFyP6D5weKh23g9yoUykq2uEo=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b2189fa cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=JfrnYn6hAAAA:8
 a=EUspDBNiAAAA:8 a=hdWFvRFsCkmbXaADS14A:9 a=CjuIK1q_8ugA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-ORIG-GUID: YpSXcDHOLEqHwHvj3WyhOqXROhsjUKHK
X-Proofpoint-GUID: YpSXcDHOLEqHwHvj3WyhOqXROhsjUKHK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX91h/tGLHSPj5
 ICktIRD7I+SXzfVaotiST++RPMg44H9zcLGaSxzVpm8kwP85gNk+Lmo1UauCKsEWwm9lG/vIXlO
 LZ60O8a7UeAqx6x/zFi7dtlFXEF4QeltzYMIjq9qfaceQPYnN2rKVHj/MG+DFKUbM/pDCPWpuiF
 h+wdbHCw5ro3ZgQ12EJ6mCStMkceP1qXeOWXKLYQ3ZzKZfIESb4bRlqUwa+wz292kFE1UKG/7RF
 mqzH9k6/8LeRf2LwPuC/YXIquamSKYYwsE0DYJTrQ/V4QO1AZ2ZPb2sqr7ym1G/G0GuJ51KiHS8
 JFWpBxQW4TaIBz1BmSFjB0SCljSu33zm0YCJzDoGyKZMrzw8pc4AgJlsl8/mo4Spvqui6GLsCPr
 W9oskHeNYoQ1kHqBNC77gcysYeBH1hoYLro+pUSj5kf/Ih3x8uKGlMvj2d+3N2PYUVVyuWK+xPJ
 LeROk7coFmWFa9k///g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150074

On Tue, Aug 18, 2026 at 12:02:14PM +0200, Konrad Dybcio wrote:
> On 8/10/26 5:42 PM, Dmitry Baryshkov wrote:
> > The msm chipidea glue enables runtime PM with pm_runtime_no_callbacks()
> > and nothing pinning it active. Right after a successful probe the
> > driver core's pm_request_idle() runtime-suspends the glue (the ci core
> > child has runtime PM disabled, so it does not hold its parent), and
> > when the glue sits in a power domain - the HSIC instances live in the
> > USB_HS_HSIC GDSC on msm8974 - genpd then powers the domain off
> > underneath the running controller. The EHCI register file reads back
> > zeroes, an onboard hub's connect is never seen, and subsequent bus
> > accesses into the unpowered block wedge the interconnect, eventually
> > taking the whole SoC down.
> > 
> > Pin the glue runtime-active so the domain stays powered for the
> > lifetime of the controller. Proper low-power handling can later be
> > built on the child's runtime PM together with the HSIC wakeup
> > interrupt.
> > 
> > Fixes: 2d0cdcc5a0e4 ("USB: gadget: Implement runtime PM for MSM bus glue driver")
> > Assisted-by: Claude:claude-fable-5
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> 
> FWIW downstream seems to implement "real" runpm, so perhaps your
> agent can have some fun with that

Yes, and it's a separate piece of work. It needs low-power handling for
the PHYs, the HSIC wakeup interrupt and restoring the controller after
the GDSC is turned off, for both the OTG and the HSIC instances. v2
keeps the usage count and the commit message explains why; runtime PM
will come as a separate series.

> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> 
> Konrad
> 
> -- 
> linux-phy mailing list
> linux-phy@lists.infradead.org
> https://lists.infradead.org/mailman/listinfo/linux-phy

-- 
With best wishes
Dmitry
