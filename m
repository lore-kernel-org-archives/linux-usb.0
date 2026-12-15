Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341168;
	b=YY23fJC8JA4DoUBF9Z3JZHKDcSoLaxEUF64xQMRzg3Y6aFN+Up48ZCQ4Q37it7CRZJoV
	 9AWPYyopmylpvqk5+Uqq9afk6IzXufyIhROZuVjcNWt5chnRy/Z4QVGgN5vE6Kd+MqcNI
	 b8tEQsEasscHerOQVrA7wuT6Kr2drZJg6KwVUmJkW0PL0c9/Io7OnPZbV1m8jcXsPH24b
	 F+SVUOPmYCoUGgxSSdtn5i+pFXjWWjd1FwGTNt+7dBTxz+CxeljGcpQlX1qBAX+udQYj3
	 7ZA4kq0ElqkIfqLgPfUUiU7z9L6rrJ3e/HDXxV9yQUScp7wdlsaNrbvBPIuYQwrv2gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341168;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VryRTZaNlWQBPkDfzYl+gF5tJcdKBrO5EnSUGmQ7dOE=;
	b=22qafR3fhc1rJZNKHmH+ngFJqybeok7a9Y1W59C2bQCuQGby5HcQqUSIaNzoVosUtVwe
	 xe3TD/wZJhmPsd157DI0aAuvY2pEl0OvQPPk/B2VuxuW546d10Zkwpq8ve/mAWDpDJ72z
	 647MRnasb4YeIvuWC/3X27a1Wb1++RbaUE3/GV8uFMSjXu8sV916XZx5PJ1X6itXiisrq
	 D18CeeHjWqYS8Kq2YzEeHeB7/s0EtUy5bU7/K0TtpEEv3O090vIxV+VpCa0pXo263Q4JP
	 up/JCarF2IW+3zKWNwYINhgklUjQpnwZRgAoeTE8ymnISkUPMThKApOrreKJ0bZzRew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A1rM+4iL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="UIo5ybP/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D198606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 13:26:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D198606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A1rM+4iL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UIo5ybP/
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD15GX3191574
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 13:26:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VryRTZaNlWQBPkDfzYl+gF5tJcdKBrO5EnSUGmQ7dOE=; b=A1rM+4iL8usGD9S1
	RHTV6ayOTwaKr+M6F39FX5LrMD9kHgSaWYV8J5e6YkTEipZ9nIe6cesP6auUgjX8
	42VvrBCVzgDAWKokLQzVTHAZfFKZef8cgubZQNhev/KtG9K947v86VKZPdnsam7C
	Ma7/vQKOVHBqQCzyHM5EAU5UA9DaPAAk5/Wmy6ZdPzr/ipy6l7ZCY8kE8Izqjahk
	3YSSRQnXudDmh5/PgSCU86wgtj75XcNrJHSqfPF3S4gEf+dbDkHVH2Ecsa8eAMIy
	bxnvsBCbjjNVsS0L9GcHmBuOGsqWMPw+R+9edBXZVxM5BtWPn0+m6v4hm0gHP20d
	7XF5Cg==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e1jmx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 13:26:06 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f04bdf4122so11291e0c.2
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 05:26:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341166; x=1797945966; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VryRTZaNlWQBPkDfzYl+gF5tJcdKBrO5EnSUGmQ7dOE=;
        b=UIo5ybP/9YPp8/7LdoSLiBg2PGrQqKrfk+5E2KKrvwE7mqiLTsQ3dzyKr/xOOk2sRp
         ML/T49oXDsYYiCkpttuNXl0ThaNYQswM0XROyBHcyTKxrEtOBlquw7W0UEXSg6yY07yQ
         BgR569jnX4QBGh7HA5J1Covsq+1eQy/OoTBrk/rBTU2VE0V/kTUafajKhSZZ0M9d02+e
         ttxAfuJyJ8E7U2QqqrqSd04aXX4zrxau56pBpmJ/NpXNO+0s4T6GwKn/LkvemRakk7nj
         qLdsBmehD3Yj/Q9cejN2HV1aoLyqpqqjwy0DQCNdqu7bvVtwJbtSGnlwcPzCpXdoe8Fu
         NfQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341166; x=1797945966;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VryRTZaNlWQBPkDfzYl+gF5tJcdKBrO5EnSUGmQ7dOE=;
        b=McXUm+2a+1n4Gxwgb8/OkTRVWtaPqFLX0a7fR/Q0xWfw2QSVtb5kpAkAutQajo7XTF
         GwM6FQwl9WxarD3FYQc7Ly2L0CYBlMq/7cjewf7pktAxvy5fEletwWyy/p1LGk+lOTeg
         hT+Jz85393Ek9XcHIrgytBiJvRlI1XJPYBufnaVyvv/inlpHxsGAN3cdr7hFPoLvcuyx
         oPyyvnFIMx6+wFCb9mQ2txkX4JXJjSqLesOEuC8XoNyLkla1u0Pb2bgxhtjRHSPPw1ks
         eiOFQXcyrYT3REep6dHlubSfwkoV2vswU5PZquyT2QQiDEkdYVW6RdCyklTiu2rXuss/
         zYeg==
X-Gm-Message-State: AB4q+uHAXdnFFQhK5KIngVN0GmFfT1Bqdirm+fMcNk3yj373ErOX+XnZ
	DN7FWJrZTGUPQXVm9b8+YHERsk7PCmgJtctaPYe9Mt3Ja1+YrzDM+bEsRWYUCu+Lgpyv7F653B2
	Ga9LWrnLnv74KevYhirc13uYqhugO1wymHxSf8M84DrugxbsMokOLby1rsyZTBmI=
X-Gm-Gg: AZFdTZfUNhx5mVjftLJtMFGGQ2M4xmGxJLsGl5Ub5EMI3IC9CiHShQNhFnjnvT1X+A6
	y8Y8NCgNiV7elicBhcLQnHFTT43uQU0HwsjD/POQv2xioYovvBtU60lT2SP3bTyRugDJh8irJUu
	50/wfR9B5w+1eyFqcuOs4RqRBuCvZkzAHlrOYZOKCGKVcE7NVXrmBEi78GzLHwxso2towBFVo/0
	XAqv5ijezgrYyrPSEsoMR2woJMSW33Vk9Y29kEc3M9K3a0N5fc+Nmc2c32YGFsvtUytJW0v1Rx7
	u6e39AJyQxY2eJRbhnYKFLv3bh6fD/XWOtsK9woFMv+DWKLxMnx7RBCFbmRNnpHwBF6Wte/eYC0
	lmsIhglXE7B6siCF+J4rri7FhcGL5TqZqoLDPCeeyrg1sWiGdl2m+p5Vh6/CfOevBSgBOaPs=
X-Received: by 2002:a05:6122:6b8a:10b0:5f0:4838:5672 with SMTP id 71dfb90a1353d-5f1a15dbd58mr538949e0c.0.1797341165612;
        Tue, 15 Dec 2026 05:26:05 -0800 (PST)
X-Received: by 2002:a05:6122:6b8a:10b0:5f0:4838:5672 with SMTP id 71dfb90a1353d-5f1a15dbd58mr538938e0c.0.1797341165157;
        Tue, 15 Dec 2026 05:26:05 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578d3914sm57901366b.69.2026.12.15.05.26.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 05:26:04 -0800 (PST)
Message-ID: <9ecf845d-d05c-4f24-b7cc-375e8fe240d9@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:26:02 +0100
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
Subject: Re: [PATCH] usb: typec: mux: ps883x: add VDDIO stabilizing delay on
 power-up
To: jens.glathe@oldschoolsolutions.biz,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, Josh Pozzolo <sweatshopking@gmail.com>,
        Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
References: <20261212-ps883x_vddio_delay-v1-1-95b2f8c7814f@oldschoolsolutions.biz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261212-ps883x_vddio_delay-v1-1-95b2f8c7814f@oldschoolsolutions.biz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfXzT94IZZF8A5w
 j5nk2nbCT43ayK4zpweQceY2hYHYkXEZQwB9Q8Ut0EOiHzWuCOrWMCJLby3UX+EFN8nIP/VgHfi
 4xss7iJDvo0BfsISAeh8QDlosQY0pAM=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b213fee cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=NEAV23lmAAAA:8 a=gxl3bz0cAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8
 a=KCkbT4e9AzkCWPI4ID0A:9 a=QEXdDO2ut3YA:10 a=tNoRWFLymzeba-QzToBc:22
 a=kiRiLd-pWN9FGgpmzFdl:22
X-Proofpoint-ORIG-GUID: u7lFLxFoA-DtPWAhYyZV7BRBfoyzfBbl
X-Proofpoint-GUID: u7lFLxFoA-DtPWAhYyZV7BRBfoyzfBbl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfXwCRVlMzVJTZ/
 GfXiqxNwgJMerWVsG90IhsaJ6saLDYTrIRLqt5a6ZplxI/dGvxmINWavvJiamiR5z857PMNci+6
 3BxNTHK3rpyeKNE7bHdOfp7u3bdSCVXwXUciDc7T0zFL1Qy6evKHXjqyeoK6s2zN8SbIMPjdyuC
 wG6YtTl6B7uyOF0pWhLhNe8z0HF/5wKYNtdLE2967JIDGZPF1mrBSYwY/8Cb1jKJX+STSdVfh5P
 V42oZCrHIcUS2p9CVPjxWGyNYsEgy6w1NtG8n8OakaX2rPva1djLICyz73wC6gIbVj5j/joP9gn
 sV0XIzH2zDLFAYGEt3fMduKIXBpkLiIHaOwR4rfggla0eSFyfVjtlDqi+1kvida76TsIDoihn/X
 YqSR/47T/DdhmwWPv17PKP2jt5ipYJFRVFFSygYC1c5+I/6yNmahGqW4kdERSbHzZa4Y9RQsax1
 OOj0ReygVx1V8FYeMOQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150053

On 12/12/26 9:28 PM, Jens Glathe via B4 Relay wrote:
> From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
> 
> Since commit b38fa168a848 ("usb: typec: mux: ps883x: Power the retimer
> off when not in use"), ps883x_configure() powers the retimer back up
> when a Type-C event arrives while it is in reset. Unlike probe, that
> path releases reset immediately after enabling the VDD IO supply,
> without the stabilizing pre-delay that probe waits before deasserting
> reset.
> 
> Factor the reset-release sequence out into ps883x_release_reset() and
> use it in both ps883x_retimer_probe() and ps883x_configure(), using
> msleep(20) rather than usleep_range(4000, 14000) since a tight wakeup
> is not needed here. The delay is only taken when bringing the retimer
> out of reset after inactivity.
> 
> Thanks to Josh Pozzolo (sweatshopking) for investigating the PS8830
> power-up timing on the Surface Pro 11 and suggesting adding the VDD IO
> stabilizing delay on the runtime power-up path.
> 
> Link: https://github.com/dwhinham/archiso-aarch64-sp11/issues/42
> Fixes: b38fa168a848 ("usb: typec: mux: ps883x: Power the retimer off when not in use")
> Suggested-by: Josh Pozzolo <sweatshopking@gmail.com>
> Signed-off-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
