Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796530964;
	b=SoLQI6fv9nvo7/hsOOiQHVYI4x9ceyICmfb8mLDMuFoDgszdpn5QpYdEhOSuT1bhLP07
	 uqogXATi+PerudHyZADW/SPSm8YPIy5wqFzzboBWUUi4RheIqA4rWRFgg2c3ng3dNgOEX
	 dSojmYBXgu05DhXnIlYciVSwTnNKaOAcc22q40X5JH8u+klQ65XJFjBjYj+JiA870fWso
	 cbj9VUYqB6++IGmSAOrdK4BdwRhjV39jWhvdAFb3PnLpkCS/QmMQwz8a1Azwyf/i1+7P0
	 +DnwtuQDrBB9rES1Cn89CYeFIYBP8MYp8wlk1eaTq+zLp2NPT7zR7MHa/tS1WgRfKoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796530964;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NsEFRpRJ4Q+4eeePV8WgUomX6e+0bl8Ongbu9Gh090M=;
	b=370qAptl3jdOtBpsizrup0/hMr7fULd/vRS7wklVxCrelxPne60sPWVncEb7ruDqHvG3
	 ioESofN6hI4cKsfHLfJ6YYFGwBpydhMStsGEhQVBYtc5jK2zF2wyN88oaohn+8bax66k8
	 DULFpA3geERj3PbmM8a2+4i7bP/NdKoEYxx4GuZHYkR4oJxBn15cmR+OKCTde5pF1Wcyj
	 jWD4SfVmuA0cL/ilUmahivdjsw317Ldm4E8jHHNcSQD/O1fOdCrmM5ckAAUcYYXiwS5Ji
	 mAa1QemJDVUJXtzEpAwKKCj5vMBzOOcwoP9s4larRs05LrwVq4/7or7hCOzNwQC+xzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hzBEM9rQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="CvP4S5d/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 720B3606A321
	for <linux-usb@vger.kernel.org>; Sun,  6 Dec 2026 04:22:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 720B3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hzBEM9rQ;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CvP4S5d/
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B63Q79r4026893
	for <linux-usb@vger.kernel.org>; Sun, 6 Dec 2026 04:22:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=NsEFRpRJ4Q+4eeePV8WgUomX
	6e+0bl8Ongbu9Gh090M=; b=hzBEM9rQHQY7R7KftxGjLwrvAYKrOO5807FNijf0
	MwWNSKmNbEZfQN9WH4SeE1aBsrVvHG9LgGLnSOWMaf6PET0LhiL2qjFS10PITWFH
	maM+sfgjaKeU0OJmqYR2z0kFvRoJEY0jue89zCV9M42Ck87uxJpg6shPsp4aHhwJ
	P8VdJonM9HKbs2mo2pw9/JtEOpPbv0toY2uJgOIwSyshWDd8Lxj8F5pyUlgM0Fe/
	GsCwv5w1nhkXl7Hl4hPhqCjTc0aqpl/S40vQZ/blqbsh3yZtP8hwZzMUQI5IwrIi
	8a1m7ub1g6a1nGeYkuwwIPkvBybC9WhmRvWshYRn/+XE/g==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbn4u0rm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Sun, 06 Dec 2026 04:22:43 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso3443362eec.1
        for <linux-usb@vger.kernel.org>; Sat, 05 Dec 2026 20:22:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796530963; x=1797135763; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NsEFRpRJ4Q+4eeePV8WgUomX6e+0bl8Ongbu9Gh090M=;
        b=CvP4S5d/b8WADkNv4Tk5Qxo/DBzZTTNV7pDhZlKRrkWb+QMd9BGBtmaM0711xCJofv
         t83PG87mHolOXIBkfrMkMfLqQCkNEIapffVuDwWuZiExRJq67UfT7H94j5E94u6dyaMZ
         LRorsgwpntqcWMB9M2UF/BCyVMUmmYQNP68attkcYMdZsCdZ/FUFfo0Rbax9Ryrqgf6H
         aMBK2S+mnwuFNqV7K78RqdLWcNoAyGfNmSdmZ1SWhfUAwBBDMCok9CubexLZ33ZOQhCc
         4Ssm2ZW/EFSKDH9P6PWBYBXHNnKjVwv8rKw3KxZbYoMsXqWkTEYr0mH91Cv0l1JM2fz+
         tlOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796530963; x=1797135763;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NsEFRpRJ4Q+4eeePV8WgUomX6e+0bl8Ongbu9Gh090M=;
        b=td1V+QD1dIFbirvrNBbb1nGbgcVzRFBCYGDG2ofXYmez3H9KGX7ZkyWHsc/rp1/IPN
         muhI16GHn3B8C/ndaB7XKBbauxsBPWXmkH7jrE/R7pg5a1s1NnRMwoFIN4xgGsErcnbb
         xHc+lBmV71k0EJrajg8wwe0jYEVr210RDjuRoZx2akO1fY+Qst3mL8FWtP/kKnHLSZ6x
         edCuwuWNtkcxgBQjgUQioq8azdLCVlgqu35zUM0NAflTaJ2qpBHtxGn0us9imxaur4vZ
         R4MmTNC6bFGgqwxxHEjXUFvgljxFumsh8INkol8ZBBYzn0iGvxDvcSE3nZeDfcHUWExF
         Hxkg==
X-Forwarded-Encrypted: i=1; AL+hErFgqrjIET71IUzXK8fkpMjIW7n1hOVLPg+UyzIADuKK9AMuBxQb1DZW7zEPQlLAHJ4E5Q2ghl8OWhk=@vger.kernel.org
X-Gm-Message-State: AB4q+uE13/JYI6IC3u0RVxLd65v9CVcXjeQGfewltm2grZPSOtke/PER
	81/Ab9NTwZWX+xMyAu0dBjQHVxlUHbw0EzGfEXCiMBkhruwhbfit3NYfFDXuML7LzTL2Vp737qo
	0T2ikTqIcS7IIqsVdx+MWFAdsiOZQjmdELBuPqLf0vpw/JFMIxV8CTHmP96RK7Tc=
X-Gm-Gg: AZFdTZfCAkvNOQFDflnP+88keNxbUQOIgOuJslwnz7BbdfhLWZchxsebAwZlqGikv0w
	WS/1YlVqWslBbB+9lch1GhwaknyNxoiUY1jjsCYGCH5PA27H0ZrB/yKsHU2Nn2H5OGr66ni9Ll6
	VsdEyMG+INCzWSrwS3WTSbY0wu8s/r49GIZzHL1rcJGYVpOh58ixYhzFvek3oGA5GHQheAK0VeH
	H/S+tl7o9oLV0gDO0ukD6X+qL4jOeZEE3hv0nb9Sk54EomawYjzyXRFvP0qdbCIlxhK82yRRXOk
	42SnZQxmlrdGc52KNxrImRl8KvnrIUK6KKITD4y9IlV8NBnBfRbBAugQ7ldkzQ9YTTc/RNFQARX
	ha3/rCCFcchoE54fffbUYqiVWDNsZiL9wMmXFVIRWnHSs4LhfMT6knxV2rLMSmOpfYnix7tuymm
	gpVjKaQmqm2u+N+4oTdwpw
X-Received: by 2002:a05:7300:430b:b0:386:b7d0:adb3 with SMTP id 5a478bee46e88-387521e1bcemr9373015eec.30.1796530962682;
        Sat, 05 Dec 2026 20:22:42 -0800 (PST)
X-Received: by 2002:a05:7300:430b:b0:386:b7d0:adb3 with SMTP id 5a478bee46e88-387521e1bcemr9372985eec.30.1796530962161;
        Sat, 05 Dec 2026 20:22:42 -0800 (PST)
Received: from hu-petche-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bc9fsm24545576eec.6.2026.12.05.20.22.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 20:22:41 -0800 (PST)
Date: Sat, 5 Dec 2026 20:22:39 -0800
From: Peter Chen <peter.chen@oss.qualcomm.com>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Johan Hovold <johan@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Udipto Goswami <udipto.goswami@oss.qualcomm.com>,
        Jack Pham <jack.pham@oss.qualcomm.com>,
        Pratham Pratap <pratham.pratap@oss.qualcomm.com>,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        Prashanth K <prashanth.k@oss.qualcomm.com>,
        Elson Serrao <elson.serrao@oss.qualcomm.com>,
        "cros-qcom-dts-watchers@chromium.org" <cros-qcom-dts-watchers@chromium.org>,
        "linux-arm-msm@vger.kernel.org" <linux-arm-msm@vger.kernel.org>,
        "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 0/1] usb: dwc3: qcom: Keep wakeup option default off
Message-ID: <axTjD5Ha5j81qjRx@hu-petche-lv.qualcomm.com>
References: <20261110092157.2989350-1-peter.chen@oss.qualcomm.com>
 <avUMs981FKk7Kr3a@vbox>
 <avV0Y5dLG0HOD1ny@hu-petche-lv.qualcomm.com>
 <awT8VH-ZccQXmw-G@vbox>
 <awZoaJ6Wlfuxvuit@hu-petche-lv.qualcomm.com>
 <axDSf7Fdaht9Qd9D@vbox>
 <axFVN1Hexh9T9WmH@hu-petche-lv.qualcomm.com>
 <axIqBQ5A2xrEd4XD@vbox>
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
In-Reply-To: <axIqBQ5A2xrEd4XD@vbox>
X-Proofpoint-ORIG-GUID: vdie8MTx7hOcRATWBU_2sQarO6i996e-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAxNSBTYWx0ZWRfX4b2Jlm2dbERE
 +rp8qMy1YGvTOS8vtyqnUlNbo//RUUn7fk0YWJj/diSfhyjZ6/m2NMeh3VBG98N8CvwcwYbbKig
 NFUOopLZ29iAnBqEX+8zooHgFRw3xAQ=
X-Authority-Analysis: v=2.4 cv=QvLLTlyd c=1 sm=1 tr=0 ts=6b14e313 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=OCQ_-0m32_B1aKyM6iYA:9 a=CjuIK1q_8ugA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: vdie8MTx7hOcRATWBU_2sQarO6i996e-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAxNSBTYWx0ZWRfX75Wov8fYhonO
 g82cAsw/285RSUZCtSz6X3zQNk7pBI7sVJW7Es962Pgw/5bMA22KyWapJCmwsDuiez4SAyPZtsU
 g9RaMst2joYDVSPvPDSYMqfNUd5gc+sXCendvQQecYLeb0xVkf6ipvGZIttBwGocNsRMBFV0Ikk
 SuKX2FNY0nLmePoUqx1FdX7zCcuYl4rm6Zvi99QSw6mfO7HsJ8R4gja0/JBoZEXMxWo2vb6Fp9U
 LuWy6B2NoOWxpNjj0LQux4/pj7CjL96v8ztZFqBshZytQtXN0scVQNGSaZjQhyV8uR1oMqS65o/
 0znWPQAUzVsLcMf0l6hkUqis4bnJ3etXhcHS2FI38z8FfYC4TSONy5AXZ4xQauntOvu6HpRadB/
 dJsG+Yu6JBUSW83wukVeNBvbBUvkDZKHLxJxiWGj6qHZn/J2S/DcHfXX1Sf7FVIGZEn3tI7qlzq
 E9Lro0zB9RKNx4kNxZA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0
 phishscore=0 spamscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060015

On 26-12-04 03:12:35, Thinh Nguyen wrote:
> > 
> > If both wakeup capability and wakeup option are decided by glue layer,
> > there is no reason dwc->sys_wakeup existed for dwc3 core, and there is
> > no glue layer user for that. But there are behaviour changes, I am not
> > sure if there is a regression.
> 
> We should keep sys_wakeup. It tracks the platform default setting at
> probe, which the gadget start/stop needs. The pm_prepare() change only
> affects xhci in host mode.
> 

First, whether the USB is as system wakeup source may be decided
by user at runtime, assume there is a system option at user menu
for wakeup setting, the user could change it at any time, the
default setting is not the final setting, do we align this?

If the sys_wakeup tracks default wakeup setting:

- At device mode, if the default wakeup option is off, the wakeup option 
can't control it at gadget start/stop, the wakeup option will be totally
decided by user option (/sys/../power/wakeup), could you accept this?

- At host mode, the user decides runtime wakeup setting and we don't need
to block any wakeup setting at code, and xhci follows dwc3 core's setting
at pm_prepare(), the sys_wakeup isn't needed, do you agree?

> > 
> > - At host mode: anything the user writes to xhci's own power/wakeup is
> > overwritten at every prepare. Before, it could be set independently of the parent.
> 
> That's intended. The controller's power/wakeup is the one that we should
> check. The xhci platform device is recreated on role switch, so the
> value written to it doesn't persist anyway.

Agree, although there could be pre_suspend script do that too.

> > 
> > - At device mode, current wakeup option depends on whether gadget start/stop
> > or without binding gadget driver. If delete dwc->sys_wakeup, it
> > totally depends on glue layer. For commit f9aa41130ac6 ("usb: dwc3: Properly set
> > system wakeup"), it describes a bug of enabling wakeup when gadget driver
> > is not bound, it seems some other places enable wakeup option, and read dwc3 wakeup
> > option, do some settings later. So, I am afraid there may be regression
> > for platforms which set wakeup option default on and rely on dwc3 gadget driver
> > disable it.
> 
> It's not affected if we keep sys_wakeup. For qcom, device_init_wakeup()
> should be moved before dwc3_core_probe() so sys_wakeup matches the
> glue's setting.
> 

Yes, if wakeup option is default on, the device mode driver sets
wakeup option at gadget start/stop and without bound gadget driver
situations correctly.

-- 

Thanks,
Peter Chen
