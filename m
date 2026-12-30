Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622129;
	b=JSfvQ10jN4Hkg2YmxC+8uO+2hIPycqMvimq9AF9vpHESlN9C1/WkytgQtI2muCtgnIUX
	 eoadH1BRxZAJIVmwbSzmYXQt5S3wr5xlgUazWTXKgWBOOGg3hVApejee8/hqL6Nmc5MpI
	 ajS85oRH2k2vyEs3QoAcSPVesTwikjq745L6GKIUldM4lJQt5I56GoMQA+tE23QSNPvvw
	 2EvfuquyphKyvBefemSGxZtmr2SSlyseOh7jmM1Vr4FBt0AlczdmSfXrScCIAgT+X4WnB
	 xjbfhH0thO4VaYxipKpyifGQ17Ey68S4NEPqAQPHaF+eA1NwgsuabQaNHSrXWX3YGPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622129;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=PdlXC3nPYgocb9j+R7cdvylqjQtWpfmhaE5tVhsZabw=;
	b=kV9qPL+0Uoza/d2mHEwQjDIMQfaNmtdO9FvS0XXbB2C1vUHKbDu5fk2Fh21Es1I/69Lc
	 1mKFYv2XZqtJUvxhqpbgLugP3rPleGlbH+JquDFQJeDIHUyb0B/19vrZFA/6UUh0zPJ2Z
	 Q6zAHxFrsQ1zwcH1I7fb4oIrt2F4w5Ue6t91OPw+eJ2WI4jRW+ezVogYlx/PxUp/JV2DM
	 6pakrIPtHBXbHA2iWZk6aSlTIk8HbNKq/R+xRNdnmWf5blel6UmmkKJVErOZcrioCa0Gj
	 /R6+SiWTb+D/UKsEvm2ONPyL1CRLZtmm5ge8muMF2qxWqCWlA02DjSafoMKpwku3HEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="YmYm/54r";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kr7eJson;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52AA3606A684
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 09:15:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52AA3606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YmYm/54r;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kr7eJson
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6a3IO339726
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 09:15:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PdlXC3nPYgocb9j+R7cdvylqjQtWpfmhaE5tVhsZabw=; b=YmYm/54rWdPz6In2
	4uDKGfIpRisSajw4Xo1j+C6iWgxvI2BskQNw3Ghszp9ckzePp434QoIv9OqRUjX3
	NEPjjUFhxt3CP3yAAgPNQEd51FSSjD9hOyxAZEC6M93oF4jB3MS3PAQ58RemWm6x
	XYZrff7WrmKCkS4yKqsYE2LG5CjIBTP6YE7aNQuqL7fD4jcZrSW1PQ7K65aH1lu9
	HMo62cq0H67EObVaauwpeNDge3PtmMZ2G4kcsnxwmSXWqN5g3rU7gMSZMRXnQpn7
	d55BG+fB2KPG+XcAb8JcxtVxqubL/eaR3DQJfKe2ZsnKkexyAPlLOWNFaBBbJcVC
	g+CfmQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjnpa6k4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 09:15:28 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f76b869f9aso94108145ad.1
        for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 01:15:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798622128; x=1799226928; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PdlXC3nPYgocb9j+R7cdvylqjQtWpfmhaE5tVhsZabw=;
        b=kr7eJson0iiuk74nH7FOcSinh2/JFzXPw0MSdhnTUj64NIFGk8QQmyR3/1ooPkUAh8
         URUDq43NwR67FamFWgcIwMjf89vmr9zTgfU9Ir6vv/LSZE/y2i7l6j4i0AiMJzfLuFOp
         iDZ6xSOHn5jjqE2MDX2XT7pkJ/mxgNVpUM4O9Rlp2a1p10Xjg8+STVny6D4JpXM+RRDk
         wGmxHmkEFv/0chmqPYld70NFP6tIoD2xMAQ7k10+ngLa1TI132dyzWy8pbiaa+ElkudT
         S3cA/2a4BDxMySkvZ3n880Nrs85NYr/vawqTKK9fpl+AMjckFLJSCtfkxaOKU+jPIOBq
         TZ+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622128; x=1799226928;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PdlXC3nPYgocb9j+R7cdvylqjQtWpfmhaE5tVhsZabw=;
        b=ZpraUzqWyiN3Fw6vEjVDrKdo86yGvLs3ZKMijMi479D5VZvvLsbbKBLCHES4s9+v8K
         FWJZiBdRHDnwIWVtneSI7zrWRmJjmB1WzkwyMkNlXDrcB5TAufYa2TWKGieuOPk6HzoN
         Gwz2oWYlShq7G05b38T2BA1wsOc4hSy4osikzP2ol8epzETHqybm7hiDn2aBLcJxta0J
         XZ1re7nONy4G8c2+Crxujuo53slzHXNqeqOQaUjqm4xI7FQBpvT2IzSQdDwGzTVTE0EC
         ysx8rdxpv5TngMy1cKbcFTviK0gclFzxCPAb/LvjLaZWNuRHuv8DYyNMEhI3qKy+fg9w
         dLZQ==
X-Gm-Message-State: AB4q+uE+GbTkBNSwLd4IwtIkr7E0JKJGI1x3wzQdlW0ABLKHTLuPM7Vy
	AceI8UlA6Hn9uTz7BiQ8V5U41pkm/IP0k77PC6DAhQrB67Bi3G6YB81FzhjjWrCFdZo0RE8uBHh
	1hplAmCQl1c8LlFzJ7q3d67trWqLYgZshhEvID7N12INpigs4QMitC4Doxxy8lC4=
X-Gm-Gg: AZFdTZfs07++Cbyjy1A7madyeJdVhkL0+R/SSRbD32K/HiJrFy8ZaHTVWMqGaNAp7ZT
	TYm6TtSJIPAN96MvGTzMzgil394Nr+/965WC+UTM/JepngHs6Q99W02CMMmTLR1YXOM0GnVOl57
	KlaC+NajAje9QT57RIbWw+MKFMbSbP4ZQynQg8Wn4E8Wczi9SI3jB5aYDwkY/1KYFUaSeWedYSF
	Y9GVejuI+HZhihHM8/fUUyJu0/zjiLBt9ooK4TDhoJ2xNAhclN/93IWUEHgxFdSuhmc268gW0dr
	3+HhHu3wy2Fb9lI1DmzX18dhbWU+RY1Kc9gTcSwgaNBulq2pIOAbmCW2I6M1yK/5ejR+iw7H3NX
	FcZkyTSOwhRtYzcmmGeshuAB9l4xe4Xv9rhSqPqKvsSt55ilvxLmif707TdxY/CxSBlU57MKmCF
	+yJuGBjNNgLtUzhyE=
X-Received: by 2002:a17:90b:442c:b0:3b0:968f:fdef with SMTP id 98e67ed59e1d1-3bbbb7dc4e1mr22926203a91.49.1798622127825;
        Wed, 30 Dec 2026 01:15:27 -0800 (PST)
X-Received: by 2002:a17:90b:442c:b0:3b0:968f:fdef with SMTP id 98e67ed59e1d1-3bbbb7dc4e1mr22926183a91.49.1798622127279;
        Wed, 30 Dec 2026 01:15:27 -0800 (PST)
Received: from [172.20.10.2] ([223.188.109.231])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc0099250bsm34860463a91.2.2026.12.30.01.15.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 01:15:26 -0800 (PST)
Message-ID: <26548e89-dad8-432d-8d4b-b68364df9df5@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 14:45:23 +0530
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
Subject: Re: [PATCH v7 3/6] usb: dwc3: qcom: Recover controller state after
 power loss in system suspend
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
 <20261228135115.2721732-4-faisal.hassan@oss.qualcomm.com>
 <sashiko-outbox-290508@kernel.org>
Content-Language: en-US
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-290508@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfXwtABDXjUYaSn
 LdGZQG043KDGqhirVgQ29DGxeCSyaAmtr6o4RAuWbBq/kOZV5uASIAH3RoC62Us3mLrYfwkGpxd
 UlkCotAVmZHfveBdXNyPUD8MhxP91wQ=
X-Proofpoint-ORIG-GUID: dO_AK6ihyo68leJpZonqoXDm2aqHxrN5
X-Authority-Analysis: v=2.4 cv=a/SlZkSF c=1 sm=1 tr=0 ts=6b34cbb0 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=pzFReqgUe4YA5DpiufVHDA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=KgLFhj1lbkuSEzu9UogA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfXzhRZayv+7zWX
 kAPkpQ4azB4M3gHtz8EDsNMCGxHdQIpfnai6rhN9Qk1gsJnDZd1hVPrbnQhqbfwmAB8d4qArSQX
 FVfM5flKF1x5WKQU5xnP5iAvqf37HdscTiEKsemMHYHVLIJCjjxBgmIoypqY3IcxGBFulsfLhcp
 NnOF6UyHHTT98tSnaGVhW3nxqiSeNba3ug9Vdv9s4/FbxYCmRuz9bloaC1QrG5JuvZ7EcY2LkgI
 MM4dxwpPwmFlkbmY9Opc7PlISCeHOq/vSE6+fB7w5zj0gWUEtUBCzOvMrIVNW7OJ3S74E50XZ8G
 j3ucInTDDG/0qnxncqstLkIQvm6R529aVUHBvYBFdHsSQqxeJ274/uFPhjSeW5vEq+ZMp6tjFr/
 x94NFtPksyOCj7ypg0vGXrQbZHUg7J4tIJ19olVK3LH4s2Bt4eZEE3tL2R0WqKLhbZ+CVHCOhc2
 6FCiFhqj5ys4+EGlZSA==
X-Proofpoint-GUID: dO_AK6ihyo68leJpZonqoXDm2aqHxrN5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 phishscore=0 spamscore=0
 priorityscore=1501 lowpriorityscore=0 malwarescore=0 clxscore=1015
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300034

On 28-12-2026 07:37 pm, sashiko-bot@kernel.org wrote:

>>   		return ret;
> 
> [Severity: Medium]
> Can runtime resume actually recover qcom->state_lost after a failed system
> resume?
> 
> When dwc3_qcom_resume() fails in system resume, dwc3_qcom_pm_resume() returns
> early without clearing qcom->pm_suspended or calling dwc3_pm_resume().  The
> device stays RPM_ACTIVE with clocks off (and possibly in reset), so a later
> runtime or system suspend can access unclocked DWC3 registers.
> 
> If dwc3_qcom_runtime_resume() later runs, it resets the controller and clears
> qcom->state_lost, but dwc3_resume_common() skips dwc3_core_init_for_resume()
> on PMSG_AUTO_RESUME in host and OTG modes.  It also leaves qcom->pm_suspended
> set, so qcom_dwc3_resume_irq() ignores later wakeup interrupts.
> 

A failed glue resume is not recoverable, as in mainline; it is listed as 
a limitation in the cover letter. The recovery here covers a successful 
reset only.

>>   	return 0;
> 
> [Severity: High]
> Does dwc3_qcom_resume() miss restoring QSCRATCH_GENERAL_CFG after the reset
> on controllers with qcom,select-utmi-as-pipe-clk?
> 
> dwc3_qcom_probe() keeps ignore_pipe_clk in a local variable and only calls
> dwc3_qcom_select_utmi_clk() at probe time.  Power loss and the reset wipe
> PIPE_UTMI_CLK_SEL and PIPE3_PHYSTATUS_SW, leaving dwc3_core_init_for_resume()
> waiting on a nonexistent PIPE clock on high-speed-only controllers.
> 
> Saving ignore_pipe_clk in struct dwc3_qcom and calling
> dwc3_qcom_select_utmi_clk() after enabling clocks when qcom->state_lost is
> set would restore the mux before dwc3_pm_resume().
> 

Known. The restore is carried by Filippo Falezza's "usb: dwc3: qcom: 
Restore UTMI PIPE clock on resume" [1], which this series depends on 
(see the cover letter). It has to run after the reset added here. In the 
next version the SA8255P HS-only case is derived from phy-names rather 
than the property, so that patch needs to store the derived value.

[1] 
https://lore.kernel.org/all/20261027-dwc3-utmi-resume-v1-1-ca9f0aa65783@gmail.com/

Faisal
