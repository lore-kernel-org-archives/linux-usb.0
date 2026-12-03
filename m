Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796298044;
	b=tHHx2SMhNdPTTjufor9R+IADawFcCarQAIlHEiJHXe57manv5PNtWRtkvw7Etqz2RPG1
	 VG3CwX1NvkKIvrkMX1IQL+B8V/beFup5h0iZK1DZhQ71PIqKYF5zH5wLarmxmvdP/1Xj7
	 6eHyO7ny06AG2MPWeNDkrzTPdYVKpSx56dmYVANt+Yvx60KfH9M+funMQhllODEhH4O6P
	 EvfX7gDklFJpNLIDcwYKA4FzOyezrmVWVp3rWynu1Bt1aGL6/LJFojWxq0Q7h/zdfE0aG
	 4ob/piv/QWF6jq4i9pBp5/GJQeukGon/uoc+k0/y02Z3w/0x2E21n33L0pgynxUGijQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298044;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Zd4vV92mu/L3oIuoiKX2nzpiuGVYRnF5rMypsmrqyR4=;
	b=pXttWE74l1OoS6DRrP098tcZaKnRt1lA3sfcB/D+SH7be2r2WN43mYFUSMa1gl9B7ZqE
	 eWtZJfukN3AFSgvxrRJt/jP9+aHQ3tbGMHteTVFbuHeuQ0P7udirsHutGTf0ChVkpAWyz
	 62jn8VTCv/ncaXPAzF8TwxDYI56vsoNup5kJtUPXQCHPFa9KbgkqG2E0hhJmnA3qKNA/r
	 8AMm/CB1k0mrjguG/+8sKTMMmNnrc8RvzkyU9vstOsc6r6f+sRwv6vbTNMNv/s9Je6Wn0
	 mbjfTHJOnMa0xzSfl+ovcTNad1A/EeyiphgCYOkcRHVwFwvqPuxSZ1INaIRiFx7Id+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NtByoTT2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G4KzJtc4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71D01606A322
	for <linux-usb@vger.kernel.org>; Thu,  3 Dec 2026 11:40:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71D01606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NtByoTT2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G4KzJtc4
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AG40F346236
	for <linux-usb@vger.kernel.org>; Thu, 3 Dec 2026 11:40:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Zd4vV92mu/L3oIuoiKX2nzpi
	uGVYRnF5rMypsmrqyR4=; b=NtByoTT2zF+ggb20vqPJQaaNj9CHMkdeCN3Y5XOP
	CunWY0V/CwraI8AeL6jZxiE4y9W0DkF8HUHqq6SsNKctkeYe2rYaj8Chuvg/tK5d
	hIbLu+6W02NmJ5xgqqduaPivu8lErV4Aw+WILpH3678nl8WjoirEk0BmKpOd84wi
	S3ADAGVL3Q6Q+FuinTZZtaYudIXCj+6rKFYcIssSwqBdvM6HQ1Z7T3KRWMlUfybi
	Kk4uP7vKcsxWvELE/6x60bWYQ/PbmyQjm6UIeOt28gBx98Q7u2W6CC8YlvCpZw7e
	YrH4io6185Hd4lihQaWZw79I5FkVSeITxbX82VqE3aybyw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb2sqheav-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Thu, 03 Dec 2026 11:40:43 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-384c78aa0dbso17219640eec.0
        for <linux-usb@vger.kernel.org>; Thu, 03 Dec 2026 03:40:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796298043; x=1796902843; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Zd4vV92mu/L3oIuoiKX2nzpiuGVYRnF5rMypsmrqyR4=;
        b=G4KzJtc4P3dDUUHl6zffiyj3vK3/h27nG5IhE53FrfGhTi4ExqRlbDdQGHWGM4L/QT
         UyGy0WRfifRgzLZUrvnd3ZeVuPVok8Tr2EDZq4MPUW21mxnqd1iazVGG0zWmcNPkUb5J
         nVYNPwa8zkc8Gx4+CDq5KlWIrdwEk1nwWk5M1VnzVAw3yKsm3wkjw/Hvksd7B5SIuRBJ
         EO4gMiHyOmroyUHRkIIBAo6nNcqAw92gH1VvLCb4YbAV4WKVMlUe5fGDnFhtedjkBXTQ
         oFuL9+UoFxrZ+JdMVBfV+tM8QBupEz2zCP2G9TVB3wyUpDSW5zbSF0Tkq59o7+AhmoHC
         7AXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796298043; x=1796902843;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zd4vV92mu/L3oIuoiKX2nzpiuGVYRnF5rMypsmrqyR4=;
        b=ppJ+QyytzWJk1sCmtO7NNp/BdJjPar+tHeK0XQQiSJFfOerqbMnZjSFuPyf/QgU2Fm
         1jE0AEPcyLGXv2mpntSJdf2jpsJUcErMYN1cBnVBCWYMEeRBoGo5oyOuXsETYDgTrpfX
         RAzOsxQ7RoO2euiA6lBm5JLwG4c4qECeCRUakz9k2Rjg1M0VOr+qSoqJkhWkuMwiaaFS
         gM0ZR+xagsbJBWAUiSLeezcfRlE2GsknLSJ4TVvPm33Ix7dm0Q9pjYhGsqdVYKiW7hN2
         Kypj/rw8fUovblAWeGvcdZalJauD2NrFWL49YSdkKy1xWwTbcTxAMOxAnf0XWeIqPEHh
         ERgw==
X-Forwarded-Encrypted: i=1; AL+hErFS4tsCPYMV2l8rbJ0+Znodda+7K2zZdjoE+TB1db3HxhFQPwY4PmoSlUg7MdanCT9MK6saCSWURaE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9VpSC1kp5EUx3LzRmuEWlhBhX3FPDXZ9gvrHz1OVrfkiemw29m
	nsvZA8uDup0u191IDz+at9wyt0QZdYgdkLjRKBLrSt57V2v79yKsRXQJSQXF/nluOa3W+bLnkUo
	SmkEQxO2nBt8BjwDbqZcRCz0S7kgatX6XsYN5kW9KB1ent3qLEuBVzLfFK7pfpak=
X-Gm-Gg: AZFdTZe4S3V5h+WDGOH6B63Oee4zvPsQCqKlt/AXpZEgLuQo5EN5g7woWiBVBfCCMzL
	f53wPCONNlUr3siAlJ23Tlr+WfzzjIpF7+dgay2Cj6tUQ/ax+RWZI9P9HkF2zp7dUuQxVHxwZMu
	EI9HjSntQ1T5r3Wx8214DLMxHnf2M8NryQcOQRyC7TmAmdyFuknYOlqNXFqoACy9KhmwCXALq/p
	MqXgrJ+RpHrxHslEmnNfxX4xNBQIpg5F0cleROikGX+OrzT8RnCYnkYFegKxAK5kMUdv7csfB3c
	M5FzPrIY+mga2K4CSA5lxwRfEowfTGR8vsTGqTlq8/C0URYCjvFy92kB3y2vVqQEWZwv232HTDN
	6C5QgIY67MApCRWTyAbJ+0V7eu3qH0rMqRCq303Urx2LMTJCS21z8L2UAAGT915JyBws49GzsUP
	4IR12DDIbQSU+M21XxEwpe7g==
X-Received: by 2002:a05:7301:1408:b0:387:490c:a366 with SMTP id 5a478bee46e88-387490cb58amr615030eec.41.1796298042798;
        Thu, 03 Dec 2026 03:40:42 -0800 (PST)
X-Received: by 2002:a05:7301:1408:b0:387:490c:a366 with SMTP id 5a478bee46e88-387490cb58amr615015eec.41.1796298042266;
        Thu, 03 Dec 2026 03:40:42 -0800 (PST)
Received: from hu-petche-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3866f299d0bsm113489084eec.19.2026.12.03.03.40.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:40:41 -0800 (PST)
Date: Thu, 3 Dec 2026 03:40:39 -0800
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
Message-ID: <axFVN1Hexh9T9WmH@hu-petche-lv.qualcomm.com>
References: <20261110092157.2989350-1-peter.chen@oss.qualcomm.com>
 <avUMs981FKk7Kr3a@vbox>
 <avV0Y5dLG0HOD1ny@hu-petche-lv.qualcomm.com>
 <awT8VH-ZccQXmw-G@vbox>
 <awZoaJ6Wlfuxvuit@hu-petche-lv.qualcomm.com>
 <axDSf7Fdaht9Qd9D@vbox>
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
In-Reply-To: <axDSf7Fdaht9Qd9D@vbox>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0NiBTYWx0ZWRfX8WK4XYtaC4/T
 eEFUcLL7HdeMH6+aX7ikz4mUxTtYz4Rx3rtkDZwhDTGNBjaFarjsUaEEBn1o5DW7VUXBa+56z9k
 5hc5IwnCuP3AVzbKAMPwE+x006nA5GMq7dl90Gkp7GhV6UK2S+GZ0g9kL+TfxMW8UH5sCSSxnHY
 d0skuFozzVxc8T3ko+dV0IHDyayeWlRBeg/IIoFRU8ri75+sXvcoGFToLoJOPNVVMbd2LO4+0N0
 PtAkHnXsVnouJn45qZ552j1jbi+rRUr5iM9tCKw6F41hSBPYCQ9CBSJ3hq8wXME5EQ5nhb1GZg7
 lT9Jwj088UOW6zZq/U2E67SxJBs89f1BQmZydv64w75Lgf8AmSk/CjHTa1htsGydJmoK1lXz/0F
 ZJIm2whzRbayCyDP9d+ZqHqWCJs32qtlxxnAAZNJlM2goK8Iqpd2muUxrGtR3M0SjeLoE0Y+LSH
 pxSsE7y+h6UDhQyRn+Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0NiBTYWx0ZWRfX9E4JULiV5oG3
 OCeU3rIo9LD+fM8Q3PagZIcTK3c4HFHVbYBAoEnHqZVqSgsANJ1TDElfV7ciKFrGAU+a13+nEGj
 uG7uAcZItC6+IaKjqdC6ocxO5zyMf8E=
X-Proofpoint-GUID: tcUkERJ1NkNKJ1QAlvBjiYl8v_Lxg_0a
X-Authority-Analysis: v=2.4 cv=B4IsQ+tM c=1 sm=1 tr=0 ts=6b11553b cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=WU5iSnaOKphyWlRbLPIA:9 a=CjuIK1q_8ugA:10 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: tcUkERJ1NkNKJ1QAlvBjiYl8v_Lxg_0a
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030046

On 26-12-03 02:41:47, Thinh Nguyen wrote:
> On Tue, Nov 24, 2026, Peter Chen wrote:
> > On 26-11-24 03:11:17, Thinh Nguyen wrote:
> > > On Thu, Nov 12, 2026, Peter Chen wrote:
> > > > When talking about whole system wakeup chain for USB:
> > > > dwc3 -> xhci-plat -> roothub -> downstream device
> > > > it usually depends on user program (per user option), but not bind to
> > > > kernel driver, considering some situations that USB device are disconnected
> > > > and re-connected, its wakeup option may need to re-set, and one typical
> > > > solution is enable wakeup options before system suspend.
> > > 
> > > I see. Looks like dwc->sys_wakeup is already false since
> > > device_init_wakeup() is called after dwc3_core_probe(). Can we fix that
> > > separately so xhci follows power/wakeup at suspend?
> > > 
> > 
> > Sure, but first, we need to align what behaviours we want:
> > 1. Who decides dwc3 core has wakeup capabilities?
> > dwc3 core or glue layer driver?
> 
> Glue driver since it depends on the platform.
> 
> > 2. How to decide dwc3 core has wakeup capabilities?
> > Has wakeup capabilities by default (xhci/cadence/chipidea) or depends on
> > DT/ACPI firmware setting like "wakeup-source" property?
> 
> It should be up to the glue driver.
> 
> > 3. Default on or off for wakeup option (value for power/wakeup)
> 
> It should be up to each platform. For qcom, it's up to you and Bjorn.
> 
> > 4. xhci-plat has wakeup capabilities by default, we only need to
> > set its wakeup option as default on if dwc3 core does the same thing
> > for question 3.
> > 
> 
> The xhci should follow controller's power/wakeup setting at suspend. We
> can do a check before suspend in pm_prepare(), perhaps something like
> this (not tested):
> 
> int dwc3_pm_prepare(struct dwc3 *dwc)
> {
> 	...
> 	if (dwc->xhci)
> 		device_set_wakeup_enable(&dwc->xhci->dev,
> 				device_may_wakeup(dwc->sysdev));
> 	...
> }

Good suggestion, and I tested it works.

If both wakeup capability and wakeup option are decided by glue layer,
there is no reason dwc->sys_wakeup existed for dwc3 core, and there is
no glue layer user for that. But there are behaviour changes, I am not
sure if there is a regression.

- At host mode: anything the user writes to xhci's own power/wakeup is
overwritten at every prepare. Before, it could be set independently of the parent.

- At device mode, current wakeup option depends on whether gadget start/stop
or without binding gadget driver. If delete dwc->sys_wakeup, it
totally depends on glue layer. For commit f9aa41130ac6 ("usb: dwc3: Properly set
system wakeup"), it describes a bug of enabling wakeup when gadget driver
is not bound, it seems some other places enable wakeup option, and read dwc3 wakeup
option, do some settings later. So, I am afraid there may be regression
for platforms which set wakeup option default on and rely on dwc3 gadget driver
disable it.

-- 

Thanks,
Peter Chen
