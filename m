Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797490908;
	b=q91D/tsA9S1YlNyIjQMOZlzniA3RoZi5bJh6uqoN6x5dTcm7w/rmMdJodKGjdmPmo06u
	 9a5BM53ob4F0S0+va6jftcwyw4uBT4wBNGw/IS8AykqDLNL9akWmNpk2y3wFzLaayCp5G
	 V+4S96Y/2zEAVJwr+51uk1pJDAOBHIcAWs8/9et9CU4e2Ex5YFkeBf7ebCqfVX0gOBFYK
	 pSeAWGhEtLURGnJJYDpWFFnLKDpc+mbHirhcmc0bkzUXgcOnP95n5ECtA9SCvORzX+ni9
	 Z6IIORrRkaaJLXMK+DUgUe9yKHq5fD2Fd1TFjV/Ty5pkr0e777xci3zwrwGuLcL72qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797490908;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=t4zCtGjwci8cZnqqc1X4sUEj3J3T0leaqxeuNfb8ovY=;
	b=iX+cbMVtpN3c7rD3k23+0v3dStik5FOLKqz4Qfv/aPgYg18CgkVvYieqh0jpy0OFn0Oz
	 DFPCRG9FK8ZZj6NJTyHlE25RpGro4PhzXkfwXpTsrZQ3DpP3vv8NR5JFdPzEdoxSqlvKh
	 lkNvTISr2w56zYD52cj/lmOzEFJJzQdznKnh0XmNdBgsnzdhLXQkaH0NAcE6hVkjXn2Af
	 MtPwN92V2K2dPxaXA2alqpx/swKsP+oT9nFnWV8OWlzy+4x+BFbnU6sFwkSdlX9B3IGfa
	 PPZqHOvu1MPvHs4Rc8/a1+HP/k8B4Wi+06nKVWDBT5QGcabAG+TBQQb6XueYBjUDIdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gM6OaUdc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A3TrBLRR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 518A2606A31D
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 07:01:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 518A2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gM6OaUdc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A3TrBLRR
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3b4J63584135
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 07:01:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=t4zCtGjwci8cZnqqc1X4sUEj
	3J3T0leaqxeuNfb8ovY=; b=gM6OaUdcx9C57XQCcSSP2yBy2syqcFfBxctybCi6
	4laZuU5Z7wYG3C1kYBJETYxKTnOn/bLBKtT+aX7pITF3ovmXlmfIPEGsv5iedbDo
	zRU3exo4m6r/2Qohl1wvnOvyIIjNmNnm2VbvjN6XxeFBw4UdrfvCfvfJLyJB6MD/
	2FmkqY+3W6zpQxgjbOt2xbj9JJngP2mBeBNqCMKE3wYesLsCQvYOcJz2geR2/OXc
	m8tZow8i8qoNb47nPmI0Stx65MNGD4gCIwpF6GT3j8mabVdvK/embKn3A/GDMC2O
	pbtCc0My5if5NQY0xCyLJ/Koq6zD0sqCflvgYvYaBjZQrQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse74f1d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 07:01:21 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-341eff9e381so640766eec.1
        for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 23:01:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797490880; x=1798095680; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=t4zCtGjwci8cZnqqc1X4sUEj3J3T0leaqxeuNfb8ovY=;
        b=A3TrBLRRutHU/L9frFsudlNrXndo04oEBhMmSwLkCuCBvynFJUVyQhuMYnJX7oHyOp
         bXMPWufH55LditD7rqK4JodYVqcbwy30CWedWv/DgJ5FiqPTaVccOdv+Z6awyrdz9pWK
         xvx3KlDWwESywDyGSBPjRdC4WLxc643/vSNRit87L6n7xyXzmIOLrULZIH7SsN3KcjaM
         yfp9QWIQXL1RaqiE+Y5VReKyslg1AsKnVX5xNeRwji3ClvpIyq/48VhhJCO1hTeL0sV3
         NoRDipvVz9vdV3RNqf8cjDb7Y+JBgFbwACbQXToa6dG6TX+44eiXzeV40VrfRYDkC1lB
         NnGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797490880; x=1798095680;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t4zCtGjwci8cZnqqc1X4sUEj3J3T0leaqxeuNfb8ovY=;
        b=QGkI33R7LaVd3lyQ5IGK2SpXTEhwhtojj11yJyM0QSvolC050DrTMRVPS+KFwO7trz
         XUKrrW5cDnF06wYnaWmOzoKBR6FCLQBDcfqdNWrzYf+huWziHJdA53RkRD3aczDX+56C
         9i7i9krWwYnxJ6NteWsPK0UXV79UVftIBKeQqHKVkBKOUD6hkAvw856EGY3KqdYUioV/
         hRcXxYC0lX1lJnRdt8N28VgDoWuQenXNfk8equ7fYto1q+t7UchzqjGkTBscnhzk/6Xx
         YoNmXS/VJi7dGzXPRXm3F7OhZXbBkFsAXD7d4agtU26kUah+VxC4i3xDGPVfsvaB/ArG
         G5Mg==
X-Forwarded-Encrypted: i=1; AL+hErEaJ/hqBVCmIKpURm2QQLN+2zCjeWZvFdKLhQfykFdgwLM+0JbhOD3M4KhHQkbJNobggnll8RM2rhI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCSNrokpW2JIPJozrVc2LEfGjJtSD+gEohZZV/SUbgZYnsPmYj
	b+9Jsl6eLeHSXdQG3KFSNXYoB3C6aARkOs8qW1scwHNNneeschT3Gt/W/n//m6jOzyvqoksZDdZ
	w5q83f/0UYdYyope49H7zskIFMGF1iMGjiS0E54xsnPI5JnjmOAqgDvJl5SwewLk=
X-Gm-Gg: AZFdTZdpEp8eduSaNEvdZGCKR45DB5aWfO5lXjgqSgWxYYV6kBmwlVyhNRLhA0a18pB
	eST0I+wFJ60o8q2STYXbyEjKAmJzeUXSOPTB1SImPjkLFVjCRep4Cn0vkHe6ro4h5hCEBgTq5C7
	/JCec7l83IoB9F9qN/KxZW0JROrQQER5uGcflr5s+DIjSxcQsE0c2el1AJGqP6kuCT8BJQDEVQz
	+crv1s7HC+JGtMyP33qrigtkxEhfdq6cP8e+iFSs/PvNhDY5/hXNgx9gX8YKzsA3ixryDge6c7q
	Wb73Z5f1qcU4Zn0YsSq8YsDYjM3Qcty67BeGlYFTLMyCGbZLk/fOpEgceJBVj1+PUVzMc/9gfCD
	7ScfdxSvilVN92qFsP1uwLkw/Y9YpYMCnefR9ag2LNrOh4JyM5CnSWjSzWGULrbmZFCn10jyE3g
	eHwFG9o0SrP9H1xbLWSbMMEM9te+8spscB
X-Received: by 2002:a05:7300:6da2:b0:387:52b8:e54f with SMTP id 5a478bee46e88-38a7259458cmr1081172eec.10.1797490880243;
        Wed, 16 Dec 2026 23:01:20 -0800 (PST)
X-Received: by 2002:a05:7300:6da2:b0:387:52b8:e54f with SMTP id 5a478bee46e88-38a7259458cmr1081128eec.10.1797490879540;
        Wed, 16 Dec 2026 23:01:19 -0800 (PST)
Received: from hu-petche-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a5fd0a24fsm7923862eec.16.2026.12.16.23.01.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:01:19 -0800 (PST)
Date: Wed, 16 Dec 2026 23:01:16 -0800
From: Peter Chen <peter.chen@oss.qualcomm.com>
To: Xu Yang <xu.yang_2@oss.nxp.com>, Thinh.Nguyen@synopsys.com
Cc: gregkh@linuxfoundation.org, Frank.Li@nxp.com, s.hauer@pengutronix.de,
        kernel@pengutronix.de, festevam@gmail.com, linux-usb@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, jun.li@nxp.com, advaitd@mechasystems.com
Subject: Re: [PATCH v3] usb: dwc3: wait for the port to leave RxDetect before
 xHCI reset
Message-ID: <ayOIvMlXvHi7H371@hu-petche-lv.qualcomm.com>
References: <20261216095703.1215657-1-xu.yang_2@oss.nxp.com>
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
In-Reply-To: <20261216095703.1215657-1-xu.yang_2@oss.nxp.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNyBTYWx0ZWRfX3Psp0jycY+3p
 8G4W6+UTgWh06qii7VhkTbcc7WdUrYHj8i1EIXJLq6IYsnI0QKjVA7BBpLSQ9hNKJEMU/BZrHBp
 YkwFeRvg6ZVMu9lLVvbeeUzJK3t/xOc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNyBTYWx0ZWRfX3Q1gsONGghoe
 c15WNkaaugpoxopfCXJ0CenZlNGiBClfr8WK7OWQO331M49gbrww1kRuh5N+8Xy/fBc/C4iAEPH
 MU3VKMahjY7vdDs37NT0NkeBjZK5ntriI0wwSYdPqXbVR8HItbYYlAvfI40l8g4cxPCv81S787Q
 OVw40cCI78wPE9p2fAPzifCSEMi5EeK6r0ZGvc3XBvGfyYgI+3IfB7zh0ZgkSeIvH8ak0Mvv+Y9
 9skAu39D2f5ntMtosdTLYtGbaf75Cjr+QsO60yTGs7JxROn3Rd81zYWKyU3kdtQ+dQegr5PtkzJ
 TR2Y8TfiidLG6mv8PCtnVdbZQaYoWrwJbQMou8XcQPhPm2xEfifuOOiAKFbH3lSfx2jPJGURu+s
 pwxOdXrxFbgC9AChzl0cTZLquEdS+fSsOSkPDDzubEIn4PI9rrOpf3WYmnrelB+b6YdEwyHOdDg
 zchxRaB4Owb2tdE+CCw==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b2388c1 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=hEdfcAjkDTFuX0a5:21 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=8AirrxEcAAAA:8 a=A-rJ7tJta96Rih2zpXgA:9 a=CjuIK1q_8ugA:10
 a=PxkB5W3o20Ba91AHUih5:22 a=ST-jHhOKWsTCqRlWije3:22
X-Proofpoint-ORIG-GUID: AcFIXSgt924KewxkOtQn9d-8GbOM-WAp
X-Proofpoint-GUID: AcFIXSgt924KewxkOtQn9d-8GbOM-WAp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170027

On 26-12-16 17:57:03, Xu Yang wrote:
> From: Xu Yang <xu.yang_2@nxp.com>
> 
> When the host controller loses power during system suspend, the port
> state is not retained. After power is restored, the port starts in the
> Disconnected (RxDetect) state instead of its previous Enabled (U3)
> state.
> 
> After the controller is switched back to host mode, testing on an i.MX8/9
> SoC shows that it takes about 2 ms for the port to leave RxDetect and
> enter Polling.

It may depends on controller's status. I think the state machine is at
Polling after it has run (RUN_STOP = 1) and there is a USB3 device on
the port.

> If xHCI is reset while the port is still in RxDetect, the
> port does not issue a Warm Reset.
> 
> This prevents the link from recovering because the USB3 device may
> still be in U3. Once the port enters Polling, it sends LFPS.Polling, but
> the device does not respond as expected. After three Polling attempts,
> each taking about 360 ms (tPollingLFPSTimeout), the controller reports
> the device as disconnected.
> 
> If xHCI is reset after the port has entered Polling, the port issues a
> Warm Reset and the link recovers quickly after the device responds.
> 
> Add a 2 ms delay through the xHCI resume quirk before resetting xHCI.
> This allows the port to leave RxDetect so that a Warm Reset can be
> issued, avoiding an unnecessary device disconnect during system
> resume.
> 
> @@ -80,6 +80,16 @@ static int dwc3_xhci_resume_quirk(struct usb_hcd *hcd)
>  {
>  	struct dwc3 *dwc = dev_get_drvdata(hcd->self.controller->parent);
>  
> +	if (dwc->xhci_power_lost) {
> +		/*
> +		 * The port needs some time to leave RxDetect after host mode
> +		 * is restored. Delay the xHCI reset until the port can enter
> +		 * Polling, allowing a Warm Reset to recover the USB3 link.
> +		 * The following value is tested with i.MX8/9 Soc.
> +		 */
> +		fsleep(2000);
> +	}

It makes all vendor's dwc3 controllers wait 2ms after power loss, and the xhci_resume()
will do full reset later, the reason for waiting port status to leave from
RxDetect may not convince me. Thinh, what's your opinion?

-- 

Thanks,
Peter Chen
