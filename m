Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796149288;
	b=AqokBOJ7ElIz2mwm8yvqa0FYm4pWv8j299KZBgepjI7fdaNXaAj/MZ1fS1aeufX3L9jc
	 NAUbTJU6KyVCd61e3iNeWmsw+8o9za5xky2nT1fWWhlApyG9feD8MVkLsXm/ahIKiOKXO
	 dqTXApacTIMJDvxRILFfNig6+GYMuf6GvY7hPgzJ/lmr3UFzu8EJGaLrxS3vQrmAGKho9
	 zNZiFxWX2BGkjxl2NUAfSR1KUWD/phDipVMYg76zQLIknCHO3bypFpA0FObO8WWqCiBtv
	 WRx9T9rTtYq1j3rMUJ9PNYyAZruWTfUpFyr/Hg9RCd+qH8BjjH30Annnjjbj4TsKNhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796149288;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=48nWN32OF/2V19W9P0+zCra5DuCkp4LlzCQ0q29tIig=;
	b=v7jFYYvXY4YjTtAVFnpi+jcFheSeAMrDu7u5w3LT/1Q3hNdCtuVp/OZz4eD257lpSxu1
	 epQldVJZIDeCeGVS7PlbckkPtFIrWZbBpnDKICEqjNWruFyBizrUhvD4RCH0tQK/LnkRy
	 MScLCgBM0onW+JznAjacpYwrAo9sQyxS38h1VPDtwm5s2tcC/ZUcgkeCzQMAjSw/XTRxs
	 DcrrZEMVa48v6ihX+ik5BxPCkzJFYiPGZtK0BCmtyymk4P2Up+Io6dwKR5UQ1a6aI+21V
	 NszPWEWzi0UAtCZ9FcO+50YqhhLifKJ64Djod+B5Npbc7RaHrOaKHEa9Te9o0VhPAeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XNP3wMSE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bFTDVj1S;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2689E606A320
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 18:21:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2689E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XNP3wMSE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bFTDVj1S
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7cj1284068
	for <linux-usb@vger.kernel.org>; Tue, 1 Dec 2026 18:21:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	48nWN32OF/2V19W9P0+zCra5DuCkp4LlzCQ0q29tIig=; b=XNP3wMSEtyJ89+8t
	1GeWldOIkFbaDYpC52Ep41Wfh1b9WqEX6EW6wtOUlM1B9vViUczw/OU5SL53iZl5
	LTXir/vO4tBP9FzjgOOKAPbp40BQft+91MANvXKF7ME/kXyAbV+7Uv2WdavNo2Kv
	8Dqxx2CToxc7hAno1mUxK9VStmRHUepW9uXiPtplTbQTjTr6FLUypoxBX2EyvnWk
	8RzbQf5SRLtG9AVAuMdlV40pdyQBD9UOuGNbofY3an9RSM1/eG3XtyKLtB5k/DAZ
	0CXjxbrPq5Q+wV7g5ybQgX0Y9WnoEcmdWAHAnBQQlUb6Y1gwWZ5cx9e7yySHuY7A
	bMVXbA==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng2p8n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 01 Dec 2026 18:21:27 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cde6bb2c56dso6435730a12.0
        for <linux-usb@vger.kernel.org>; Tue, 01 Dec 2026 10:21:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796149285; x=1796754085; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=48nWN32OF/2V19W9P0+zCra5DuCkp4LlzCQ0q29tIig=;
        b=bFTDVj1SlMWND8YVmMpfHjvXaz6E5YjM7TCOKAJswttfNFZSAkfZyD/wKsa5Er2A5S
         Wx37R4+SWBttuVoEnkGbF4dTie1oEhaVVVfAv1jqrqF5jdesaEgNtKSTrRoKQGOCy4ac
         EFx9f6QXk95pb574AVh+MyMHNwapR3bXvWopXFOXFQigRpuYjET6aJEC+WHiGHKX7Kel
         VvCk9/Z+R0q7qwAP6qZdjD8BaUg1SBi4RVFQS8CU3/nSZvDQHC8izaI0SN7K3NwsT9An
         TTiVWm6AlGomLEdeFMu35cU07RSUkKeo0FuSh16ZQ05kLkdpiIqJC8CMLRR+4x/67m0O
         JZoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796149285; x=1796754085;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=48nWN32OF/2V19W9P0+zCra5DuCkp4LlzCQ0q29tIig=;
        b=czic9bTtf6lEoEjQWmwvj0URCgzZxjroFNutsQfOCvX1MlAUnQzeOPIRv+jEpWO7+b
         +Skfbr2NmffZYj3nhGdfVXF7quBacR3Cg1L4jfD+kVxCktDA0IavCoDoralwEEPlcsCH
         friW/2CPxnPp4HjV2P7d45EXrV153kGwGa34EcQi/8BZOO1NnkUNnwS19ZEeNovlrFW0
         sGqLvb/sYi5LZZORwPt0cMBRvBRdkyxdsMoZ1wAIb6yxdt3J8CXcRK0crhTM0ta4BazC
         PL5lkH1U9z7Q5EEmeL6SNye6O5bj5RRCtjaBzbRGM1pu7fVFYDt2XxQoSE8gZKgCuixA
         V1Gg==
X-Forwarded-Encrypted: i=1; AL+hErFIlEDZXqZV8GPX5eGT071fYZ0c8mTzFqBEAtaeELOAHmsLjQkGM8R/zmMMLk3hVjrJLQsIPXv4R74=@vger.kernel.org
X-Gm-Message-State: APuU4Z8KhTqijddW9Ka7zLchw86w1pnjdmfzdr31uC0TDhoMO2lbbt6r
	Z5NOZPbRsxJ/Ok8Mn6JGg4tjtguhnqKr93zUXyE7x6V6ni6pzDhDxYKIv6KoAlrow4rthh9SuTS
	4/g4B/fcIrkAkKOHyux11IGssIZC/TFr1RzSAteafdki3AZRz0nJryxcb0Q2vhLw=
X-Gm-Gg: AZFdTZcukRXi57rnyuftMm8Xt5EYChsodX4ohEkzUESOqi34QuOsGjkC1265fILATQG
	xGkapz4nFTt2J9amSGMa2KfN/gnrnaeiEpNmc0c+SjU+mNE0eX+7k1nwzkLHQ2k3Q4MdtwCBS6V
	BzEn8PL33JjogxwyRFDA1IEGkiMzGHYg0/5fKKmR5YVyxPERkb7DFiH29nPkKy3AM8+GXIxbC3s
	Q5nzFDVtOod3anVgZ/GvZa4cqJ6d9kzTC2dUgHtSEWJoQOA1K2zB7r/hgLlKzhIeeug9S2DyZUP
	S0oXbbrJ4Cvk3XsVa2p4XBXta58KrzxA/oDR8UxK05CAlaCBVJjwTGQ7aZhThNVteVXhPndRH7a
	gSO5w51b7N/vqrw8aQuHd4DOpSsGDaZasf+d4QOCMDBRHId3cInqcpW2UrG467XP1AWw6zwa9lE
	kr6UQIGZvDhnMm93GJEyDUFOJDqw6oddEGrctlTLU=
X-Received: by 2002:a17:90b:17cd:b0:3ac:9599:a689 with SMTP id 98e67ed59e1d1-3b41c9d3111mr33182295a91.34.1796149285303;
        Tue, 01 Dec 2026 10:21:25 -0800 (PST)
X-Received: by 2002:a17:90b:17cd:b0:3ac:9599:a689 with SMTP id 98e67ed59e1d1-3b41c9d3111mr33182272a91.34.1796149284794;
        Tue, 01 Dec 2026 10:21:24 -0800 (PST)
Received: from [192.168.1.8] ([122.177.245.224])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b2156c2sm27003066a91.0.2026.12.01.10.21.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 10:21:24 -0800 (PST)
Message-ID: <bd837393-0a50-4239-a80f-876345aecbf1@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 23:51:17 +0530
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
Subject: Re: [PATCH RFC 2/2] usb: dwc3: qcom: Vote ICC DDR bandwidth based on
 connected device speed
To: Val Packett <val@packett.cool>
Cc: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Pratham Pratap <pratham.pratap@oss.qualcomm.com>,
        Jack Pham <jack.pham@oss.qualcomm.com>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Peter Chen <peter.chen@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261130-dynamic-icc-voting-v1-0-1a05a5320adc@oss.qualcomm.com>
 <20261130-dynamic-icc-voting-v1-2-1a05a5320adc@oss.qualcomm.com>
 <8ce228b8-b148-4454-866f-64099c34e9ac@packett.cool>
Content-Language: en-US
From: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
In-Reply-To: <8ce228b8-b148-4454-866f-64099c34e9ac@packett.cool>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: 6Bbj_RrbEAzLd1ayZysm_7r18jFR_QwT
X-Proofpoint-GUID: 6Bbj_RrbEAzLd1ayZysm_7r18jFR_QwT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3MyBTYWx0ZWRfX91KiQgYHfIMI
 QBZZqWNaZddl/BclObijdkIv9NjrUZUEU7tU4b4iVcnYStZqQpFPu5GT+whJVWVWvm7GRwtmcpl
 GTrFh4iCkUIJK90GD995zgftGmGvCjxYYMP80XCKRCFvPdq6tB8/MImaOD09ZOjTnOLXvg2k46y
 ETybKWwrhUQEgfERO+8023HgIf1C+TgdmuN3FW6xkQYg6+SgmO86xcv/OYhu6GCZws9SoUmMPE8
 DAQTaLMEZunJLfTUGBOMVlbL8Mp1kOd1SWLNdz/ctphFNe7hqbyz84AMaRCUSo8il0s+etIl3pW
 JkMM4Jy1GoshS+/QEiwnvDQ0OMxFtgmERduzh8o8oQCvLoXRxpNoQOj9PdPHWu9dGPYmTNAtUJR
 0ZWHl+xfhWPbgnnmSYuNSCScv9JZVR1rc4q94X2XZ9jl5im77fx5V1EqWlSZeYGVRDY1yKitemF
 8pvWygIcaVSiM1ZmfjA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3MyBTYWx0ZWRfXxjgCh1rK+EAZ
 4Ds4WGFfZVe7Rw2SD6pEPYNYfJN9VxmIDrxiprAdpGxAU4iPRqawnCCfgHCFL5X2TxxRxVqIJ22
 lJcXEkHclYVWxSAosUtksM68S5YL7ro=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0f1027 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=+ByU4qXqoMMfN2DNRaUv8w==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=0P3_T1nupSFQdCrnJ7kA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010073



On 12/1/2026 11:28 PM, Val Packett wrote:
> Hi,
> 
> On 11/30/26 2:41 PM, Krishna Kurapati wrote:
>> In host mode the actual transfer speed is not known at probe time. The
>> DDR interconnect bandwidth has historically been voted at the maximum
>> (SuperSpeed) value unconditionally, wasting power when only a
>> Full/High-Speed device is attached.
>>
>> Add a USB notifier that fires on USB_DEVICE_ADD / USB_DEVICE_REMOVE for
>> devices directly attached to the DWC3 root hub.  On addition, inspect
>> all USB 3.x root-hub ports via xhci_portsc_readl(). If at least one
>> SuperSpeed connection is active, vote SS bandwidth, otherwise vote HS
>> bandwidth. On removal, drop the vote back to the idle/unknown level.
>>
>> [..]
>> @@ -749,8 +828,12 @@ static int dwc3_qcom_probe(struct platform_device 
>> *pdev)
>>               qcom->current_role = USB_ROLE_DEVICE;
>>       }
>> -    qcom->dwc.glue_ops = &dwc3_qcom_glue_ops;
>> +    if (qcom->current_role == USB_ROLE_HOST) {
>> +        qcom->host_nb.notifier_call = dwc3_qcom_host_notifier;
>> +        usb_register_notify(&qcom->host_nb);
>> +    }
>> +    qcom->dwc.glue_ops = &dwc3_qcom_glue_ops;
>>       qcom->dwc.dev = dev;
>>       probe_data.dwc = &qcom->dwc;
>>       probe_data.res = &res;
>> [..]
> 
> Seems like it might be registering with a NULL function ptr or something?
> 
> CONFIG_DEBUG_NOTIFIERS's `!func_ptr_is_kernel_text(nb->notifier_call)` 
> check fires when busses are probed upon booting:
> 
> 
> [   17.606811] xhci-hcd xhci-hcd.1.auto: xHCI Host Controller
> [   17.606825] ------------[ cut here ]------------
> [   17.606826] Invalid notifier called!
> [   17.606833] WARNING: kernel/notifier.c:80 at 
> notifier_call_chain+0x80/0x1b0, CPU#0: kworker/0:0/10
> [   17.607029] CPU: 0 UID: 0 PID: 10 Comm: kworker/0:0 Tainted: G     W 
>           7.4.0-rc5-next-20261130-uwu+ #250 PREEMPT(full)
> [   17.607034] Tainted: [W]=WARN
> [   17.607035] Hardware name: Dell Inc. Latitude 7455/0FK7MX, BIOS 
> 2.13.0 09/19/2025
> [   17.607037] Workqueue: events_freezable __dwc3_set_mode
> [   17.607045] pstate: 61400009 (nZCv daif +PAN -UAO -TCO +DIT -SSBS 
> BTYPE=--)
> [   17.607091] Call trace:
> [   17.607093]  notifier_call_chain+0x80/0x1b0 (P)
> [   17.607097]  blocking_notifier_call_chain+0x4c/0x80
> [   17.607100]  usb_notify_add_bus+0x28/0x40
> [   17.607105]  usb_register_bus+0x88/0xb8
> [   17.607111]  usb_add_hcd+0x144/0x4b0
> [   17.607115]  xhci_plat_probe+0x4f4/0x6f0
> 
I did hit a NULL ptr deref when I was testing this but i fixed it before 
sending. I did test this on standalone (dr_mode==host) and 
(dr_mode==otg). Will try to repro this particular crash and fix it 
before sending next version. Thanks for reporting this.

Regards,
Krishna,
