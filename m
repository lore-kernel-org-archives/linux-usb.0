Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559864;
	b=AKSVBJEAPre/gGGZn432acHa0bYOK5hQMiipWr6WZDWyqs447En2YyxZEisJI/K8gV6u
	 eWSPPwO46Le4BOwmXEtX2MY7ZS3mLjqa04Id7dEQrUTHJiEOELub6qnvdavNxkP+Vm2el
	 Jdy1lgi7XHTYPKV9TFJEdMLrJL37if7WUMJ/oCFfPes2t8wX6WFIbXX4sRPFDkLA0i62U
	 e2ABZ0DKRWQTXHCKjMsLBgGPc48ca4LroyY8mz/uPMfpKNr/lnhqL2cro6W2O5ZuYA6oM
	 3tmBVF33p4Pq6eaBAo11RrNgqY4Y4jsV3ZlR+iW+qh8Zla9ih4/6VOjd9qYb9HeK6VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559864;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=J9w/h+F/VOGZawA49iQZx7jCS2EHxXlcr6htLw+1cNo=;
	b=VnKKWm+//9yQBgev8lQlLdVR+yJ4E6fCsIbaTSREXGMPKdmOI8Ql7NSjrbnOM4IXdmNS
	 6M3lgR69rCqIQ5AkLNYeyEhrt1ei5+VFgd0fw4yqBG7S4WPgGJ4D/X2TjopwUgaYDXba2
	 gYtwpeTLBZ0If1mpDnzNi1rjGbbo5cIAqhzqEqPLz8YFlZnQJAO2cb2iQ7qUem/yX2f9/
	 zSexMAJAPMxJ9VwLhdzfWe1ehYQNmalB029/N5StTcF/6v9mzMJHWxCcLfpt8+ugKcnRz
	 Iiv+G3qIF2BxJwg62Ihk0seQkdqgzNReqrdfVR4q0aO/qdLOyKqPYZa6mdnGD2clcjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QRbwp52g;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="YBQ/CNOv";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECAEA606A32C
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 02:11:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECAEA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QRbwp52g;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YBQ/CNOv
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHNu6JK2729622
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 02:11:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=J9w/h+F/VOGZawA49iQZx7jC
	S2EHxXlcr6htLw+1cNo=; b=QRbwp52g6Q6V7rmKapBK6/V3M6hTz8ONCPYj8kP6
	1Pm4ITlqhURpEgrxRljWDq8jvUwy6PneuqJTZW1XqGBKeaSqfmLf3JSQETmi+eDI
	WbkEVvA1vMLcL/QlmMyi8KcJtZYtjyNolPr15k6L3AYFo/xzA4fukVaMFTiZ1e/E
	jF9vNs5l1d+dVmsv3PNCZlG08JXKa4vWb+2TroSYFhpt6qRZT74/98Ny+h63G5Cv
	ja9gekq/rZZuO839RNgz6gmcC3tc3r+pcN9YPYwd8Yx3XN0uLbnPnUW/FH/H3NLn
	Q4k3kPoQGqSA87upr/SADYlGt/cYL9EEPznSADJ6qIRCGw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90tf7m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 02:11:03 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386c3309469so1984265eec.0
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 18:11:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797559862; x=1798164662; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J9w/h+F/VOGZawA49iQZx7jCS2EHxXlcr6htLw+1cNo=;
        b=YBQ/CNOvzt113bDYxoxA33nPIT1JQcHEvHgGySyVzZV9yW5fTzYqY1EUHuzvDhXkMM
         h1NcfOHOF5GmXu5mVqhELLRf5sqhkr8eRRlc2ZZPwYGF3sHOqJXJEk+bYEjOmolkW2i6
         iRwHaUcqTGFfaBoGWAHfHfwE4snKQPAHO55sM0IFJ5ios8yx77WUceoly+RzliqPBv4M
         PhOP+U6cKzeLWOIui7g5uCh55UXEUm3pCBbO4gZS88ooYEe7ucYLDN95pqlu78Z4u/Ln
         VrWRHu812XdISJCL8gJny3rB/AoRIzZ0+jyAx+Fe9kF4EDNP2Qm5kfKQOkgjR5S+hJmP
         Cv9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797559862; x=1798164662;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J9w/h+F/VOGZawA49iQZx7jCS2EHxXlcr6htLw+1cNo=;
        b=Qph+pkzl/yyerSxOfzqCbJmNhDR1HrDC6nv96/67rc+qYmYkA9j4Ftbg5WbTvrUmUx
         Ax83oIpAZIvdr8iJTwuN1foavwI1NWQ56g57w4/yhLeLrGFeYPpObTzmlfIpv8I/GvIa
         ZN8XiNHSjj/3lCzgE91h/OyqkRINnllbnOpoJzaWrKDtUF7wi2aDj7TvSVOvnnSI62rn
         oMjs790FoOsa0nmC0y/1JtcD/aUO7X8ZswTkIF69+9NuSyosOrZWccqM1Lri0iOGk6nM
         IWvonfqi2vaNeX4JTkmRk9Xu5LiCItGn++FqbTxREkNWN9NhzZmfFt5LLtJo73RnhAOm
         aHoQ==
X-Forwarded-Encrypted: i=1; AL+hErHKJxZRIv2uJRoVY75OM3n2RdUcroEDQ72iho/y0M5Khp3MtPtGwbag/3XyZrTyc7bkBwdhqrzLKYI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjv+YltD7B4+f4fNXH6Wtxs/km/z32l/rik/Irn6k5uqU/9CIV
	j2LMQ8yeMALj7weoIMuwR5OqMVILw3uuXq5EEbhLmPq5t8DP+tBf5BG4326rSALWBmwBZJWYZKh
	C7tx87sH4sDLMalvZwTLO8z+gmYfXG87DRZFJbg6Y+cCfiA5P7UN+4bCWr34bCuM=
X-Gm-Gg: AZFdTZesN5D80jcarJv3i14heeVLVGQrLlFGeFhxuEprmRXzDKVatpsAoS4DMGEYjmX
	t21QOfE5YLnJEmQqCeZwM1Ahvz99AeMT0ezS2rGK34zCa4qGWnKLmc5uvFi9Ix5/Pxwq6KpdAVg
	xQkvoz/1t3WliROujQAj/Il0ygDOLOzitmYC4toXuUght/SX8DX3pj/Wb/oLax806QXVmMCv0L4
	d87VsycugHil7/WYENrzATjdokCU0f9Yry3yHix0MvUDUSOOaRb7FlGWUWYoaw4CwXAR75lfzy6
	PsKoKN2vvgqS88draF/InsSRbKK8Ef5PfQZbE7MECm45oPvO8Jc5meWTGSJl/FWULPnqAGUlVD6
	8Pgl4UK0zU4UKiXAiEbuzC+TDaIv93i7rdgnHSarpgyN2d4CumkCIakAPy/WyPXKQpFMbOBKnJg
	S07iMwiW1rMHQBDRB5qEzlT1d0/92ayYGy
X-Received: by 2002:a05:7300:f60b:b0:389:f672:a6af with SMTP id 5a478bee46e88-38a726a8166mr4532200eec.25.1797559862250;
        Thu, 17 Dec 2026 18:11:02 -0800 (PST)
X-Received: by 2002:a05:7300:f60b:b0:389:f672:a6af with SMTP id 5a478bee46e88-38a726a8166mr4532170eec.25.1797559861665;
        Thu, 17 Dec 2026 18:11:01 -0800 (PST)
Received: from hu-petche-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a5e9da03bsm14722764eec.3.2026.12.17.18.10.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 18:11:01 -0800 (PST)
Date: Thu, 17 Dec 2026 18:10:58 -0800
From: Peter Chen <peter.chen@oss.qualcomm.com>
To: Xu Yang <xu.yang_2@oss.nxp.com>
Cc: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org, Frank.Li@nxp.com,
        s.hauer@pengutronix.de, kernel@pengutronix.de, festevam@gmail.com,
        linux-usb@vger.kernel.org, imx@lists.linux.dev,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        jun.li@nxp.com, advaitd@mechasystems.com
Subject: Re: [PATCH v3] usb: dwc3: wait for the port to leave RxDetect before
 xHCI reset
Message-ID: <aySWMp653s5Pm9Kh@hu-petche-lv.qualcomm.com>
References: <20261216095703.1215657-1-xu.yang_2@oss.nxp.com>
 <ayOIvMlXvHi7H371@hu-petche-lv.qualcomm.com>
 <5ttyqb7m7d4d6k5dlqodyyfyyfc5wf2xxa6obz3656ctjqajgp@kmojzuiojitr>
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
In-Reply-To: <5ttyqb7m7d4d6k5dlqodyyfyyfc5wf2xxa6obz3656ctjqajgp@kmojzuiojitr>
X-Proofpoint-ORIG-GUID: buwqBhAc8uUwtb3ugR52x_ETFNjq8GFf
X-Proofpoint-GUID: buwqBhAc8uUwtb3ugR52x_ETFNjq8GFf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAwOCBTYWx0ZWRfX46MRob5nT6Ct
 /81v+ix2UU2Rls1NXxs+yKbXHGoyMsTOYdb2HEJ9fZCgiXp1r6ualtILPmgQfs3s9eCMoyB0y+M
 0s8N1tFd9JpzuXepXRik3JrGn9WbNIWbnw3Yt43N+mbV8V91oZGjf+74wGLdhdFF8dUaQuBljya
 RyqRdSChsQO4Vs1N3/gN+J+Xrw1Zz9Uygdlh/PG1w1RiJ5RxuhsqM/grvCs0r5DxZSs5IQ2x66Y
 b3NMSovN7tRTP38zGrq6JikLs5BInjO6Jkfwtf7yiT3cS/677bm3gWPqxhAgkR92V+v0o7zFiNx
 39qLxkj1XTtgOHfiz/QxQnHyduoGUhN0YXeA8tIohf5uTVOQTsAtKfttPx1JgdX8ZvcHYRqjvVS
 s1yiMFD4m9g3koeZj1rYPjJ5+pnA5nLtwTeE3jOIVw/Cr9bwwBWqzmEeM+RLerjEkHpYjK4gFwy
 nVOSPalvVXLkeK+BwoQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAwOCBTYWx0ZWRfX3Gc8lLEIjqno
 JXUxMdaazKWQe00kJCSP/ml+wlWI4zRZKRwEdGZjYYI6jFjd/9lcLK4ph6WvyrAqRAZ5q3GGZAB
 TKFL/FbIBLEEEX4t0wrBKi/LvBzse8g=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b249637 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=hEdfcAjkDTFuX0a5:21 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=8AirrxEcAAAA:8 a=6lb1Hac2r3ysAUP6TZ4A:9 a=CjuIK1q_8ugA:10
 a=scEy_gLbYbu1JhEsrz4S:22 a=ST-jHhOKWsTCqRlWije3:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_07,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180008

On 26-12-17 19:18:33, Xu Yang wrote:
> Hi Peter,
> 
> On Wed, Dec 16, 2026 at 11:01:16PM -0800, Peter Chen wrote:
> > On 26-12-16 17:57:03, Xu Yang wrote:
> > > From: Xu Yang <xu.yang_2@nxp.com>
> > > 
> > > When the host controller loses power during system suspend, the port
> > > state is not retained. After power is restored, the port starts in the
> > > Disconnected (RxDetect) state instead of its previous Enabled (U3)
> > > state.
> > > 
> > > After the controller is switched back to host mode, testing on an i.MX8/9
> > > SoC shows that it takes about 2 ms for the port to leave RxDetect and
> > > enter Polling.
> > 
> > It may depends on controller's status. I think the state machine is at
> > Polling after it has run (RUN_STOP = 1) and there is a USB3 device on
> > the port.
> 
> After restoring PRTCAPDIR to host mode, I observed that the port remained
> in the Disconnected (RxDetect) state instead of transitioning to Polling
> within 2 ms, even though HCRST and RUN_STOP had been set to 1.

It is strange that the xHCI register bits HCRST & RUN_STOP are 1 without
software intervention, especially it is from power loss. I dumped the
related registers at qcom platform for power loss situation:

[before fsleep] USBCMD=0x00000004 HCRST=0 RUN_STOP=0 USBSTS=0x00000011 HCH=1 CNR=0

> 
> I confirmed with Synopsys support that this approximately 2 ms delay is
> caused by negotiation between the USB controller and PHY, potentially
> involving power and clock initialization.
> 
> If HCRST and RUN_STOP are set to 1 during this period, the USB3 device
> will not exit the suspended state because it expects either a GoToU0 or
> a Warm Reset.

I suspect imx8/imx9's controller and phy's power are not really lost,
otherwise the link should be at disconnection state during system suspend.

> > 
> > It makes all vendor's dwc3 controllers wait 2ms after power loss, and the xhci_resume()
> > will do full reset later, the reason for waiting port status to leave from
> > RxDetect may not convince me. Thinh, what's your opinion?
> 
> Yes, it will apply to all. The issue is timing-dependent and not always reproducible
> due to the relatively short ~2 ms window. It is easily reproducible on i.MX8MP, but
> on i.MX95, I can only reproduce it by deliberately adjusting the timing.
> 
> Based on my discussion with Synopsys support, it seems that the same behavior applies
> to other DWC3 controllers. However, I'm fine with limiting the change to i.MX SoCs if
> needed.
> 

Like above, I still suspect it is i.mx USB specific power state requires
this timing, besides, if there is no device on the port, you may not need
this delay.

-- 

Thanks,
Peter Chen
