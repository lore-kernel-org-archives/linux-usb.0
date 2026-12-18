Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797568649;
	b=aGbGXd39VlitPF5JuoasxDVYom4fPx1WFw4vbXcvXdM+Kw50gDkuMCSXj3dmSuD9H0Yq
	 PfTCdoe4OT/+bCMB+tKBhWcMhIslT2CBaJ+6hG9cM61BXM99pVTYThmAtiWuA8zL97sHQ
	 ziSzcbIKUa/xqLt/IPteBHgYWnbH/1CAmxHwlE++8D5l+3p2v7pZ3Ob0RYcTdbiYua/Pq
	 LB65m/6+ybv46tCqZdtcrXwcDC6kiSYpwxt5z4n0gmrfpyRRJCOuIFgbp2JdfF5RnIWi8
	 6eN9XXfUD/2XoKcJuHvyIXL/Zz9/D6B2uSl+iVhRiWbAip7jUQYaowL36CRoyISZJIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797568649;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=I1Ii3NOSM8+h09Xf9yO4WRPiUwYMEghKNP+Q5ec1B+s=;
	b=Mlb38nm3PKoIDsEILN4q+lUKR1kY/ry9Pi/eUXVm0tELFPsV6C27+8shPCrbZT6H1h3N
	 SGEDZtn6nw/pLANZEMEVkKMPH5rdi8q8RLR6gFOd/0WGbvdCem5NNPFWV7gCBTKZ+LuGN
	 zaRN/vL6TMcXIliMhp8waMIx1PDTmwVgowjEywlyh8UB5XxTIAWR/dXUePK2FAp+QT3fk
	 8p0ViytYVnnDMY+FkUfiNim+RWpJ6Cs9pYL/QxmO8cWacA0AwXEzIAVIgfXxuhAG6/MMX
	 zEMwict+0tQRbhQsxwAwELADMGckaULBJvwonsg3o2ipNZ5YS22/iuF7Ivb/IkWazJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j5lMs8VD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iPv66cFC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B59C606A31D
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 04:37:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B59C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j5lMs8VD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iPv66cFC
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3axHX938051
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 04:37:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=I1Ii3NOSM8+h09Xf9yO4WRPi
	UwYMEghKNP+Q5ec1B+s=; b=j5lMs8VD4WZ6RvWupoGu4WWMZlNSRjxQfULAZ/ab
	1auf73efclXUNIqHIQKBSD9a5rgKWw/Uzpx1uUm6IhmEL//61GqaU3MPs/GuWt8s
	T/8eN32E0/n+8z+qh0QFXleiaHbAi3eGvUqfGLS7BhMBz9pw5hTwkvGZcWl+w8Dl
	eNa2fX6fdOpBxUBip8aEhKQU+JYxefQIIM9nn69ECF0CbuHwpGT6QdF9S4J/j0YF
	2dQujNfma2Wcnxr9KFA+TTbKa9gH0fvHdoikEjsDk9MwargbwSpuRTWYYejwk1TF
	rG/Fqg+zuAcaQaIkCiBo0c9ERInbxwU7/8aNxkVAhzijAg==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum58ehk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 04:37:27 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-139b62317d0so4570801c88.0
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 20:37:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797568647; x=1798173447; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I1Ii3NOSM8+h09Xf9yO4WRPiUwYMEghKNP+Q5ec1B+s=;
        b=iPv66cFCoh5sR0mPxVD5sgR318s2ihuihHB5VtKUkudZlGbqewzntDTIzaFtgKR/oo
         xl0R+pUhqWhEayBGMyCy3eADi7LzY6C+K3lBWnuT8mDzDpc7VVagYGO1/uaX2YZLXiPP
         8OFK7lFVmAoiZz9v3AXEnfSPbw1Agd5JMgiYj8ynNvJAA4SOrEJvTEtwrZbjymR+Io3k
         CKxrG48VZ8ihkk2XCd6iY8i61GEZl71TcsHliThgf1IWRwHkzvRSM8A3pFfZZtbRDKPO
         7THmCe20oyGuY8hFmK+kTBJDfXiZfAfnahZ7KL0UYrhvYl0JuoAzCwGrSS6tCQBlXJYL
         iClg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797568647; x=1798173447;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I1Ii3NOSM8+h09Xf9yO4WRPiUwYMEghKNP+Q5ec1B+s=;
        b=mEkbx36eZ2wo/wCzB9yqWl//ccDbiipkscBlL2sbUCo4QrGnoFyuD6OsFF2nhifU0j
         2jqeuT9iUcHMY/oL2uZCPUDO17O9SOVlK0zsNkVG5Li4uPhQaJs8NF+8VBnEf//wNtn5
         NqyVdwCTiA0KPHuJqjb8g68aw1WlzNy78vb0FeIlfvuud3CginBpAKiDnZopfstUJ729
         KzOEhtAhBuVc35dp0IRNE3Bx6vNRHdZUvZPXHh4awfxKwGuohMagskOBLyjmKaD+7ARy
         JfqkbIMQqA2rPgoONqslMiUyG8NE27wQXQAuHjhvxwdFkL5+E/hdPPZceA0PA2nsr0fZ
         YKKg==
X-Forwarded-Encrypted: i=1; AL+hErFvBrbTHOU1e/ce3Cy0CTDgFTtxgB9BDnMUBV+qtM9icCcWt5aPXplxKlVfyW/ySJP4MFtexuo4EFs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBdLU0l453CZGqnMzjKpAG9dk/8CY+GYYFZOADym/fiA+KiNKG
	R+pirU9vfIxA0Q18FakW4eRgL6UTqo0mKPJzcJeCDyYJ3W+lArE/ygoJSRqq4xaWy2X9KIp2Cs5
	+Byadt6xNjMfhjStiLix6dnJ0c+O41YmVrslnVKe+gFq0rhQeuQn8Fj/UIEQSWfM=
X-Gm-Gg: AZFdTZeb4r3fuL+HJM2R+kFSP90vclBO6AmacyWGQYruPjHvyUzySdklvCGjzAtjWhc
	0XBeMe/Uu7U33xJR3tQl0sIAVw1BwxV8fSFKEAHYUVfdrf2R8XsC7z7zbedD1Ai1EV2Otmvj4OC
	yi7E24VBNyIhj47sf1pnwOE2nsOBPFh6gFdCjAzsFKSlzooQiukKUdXII5CFUXz+5H2kP/2NU93
	JqFMPMTW7VH89QLvf79LmbRQvSzieCCW681Y4rhXmkCYzLvOahihsDCsT1MgQbDnPsISoDe4Eqi
	A2Bo93rXcvF8QAr36PvVRmPMSbLf6JEqIFSKGKZAUrVoUM1Ij75aq0fJ8BWb/75eDF7zlP6AwRX
	A8R8tbt74BZ5VDxGmowY6DRdVULJsGqT8K+QbPRVtSpK1zIwIcTTgK67vVpFv7I35rhx3BcV/rO
	ZyLDwQJKV3M8WJpdxSsjMHZaYzRtQKCy7tZA==
X-Received: by 2002:a05:701a:cc10:10b0:1b5:e9d:c641 with SMTP id a92af1059eb24-1bc0acc7da0mr4052104c88.18.1797568647013;
        Thu, 17 Dec 2026 20:37:27 -0800 (PST)
X-Received: by 2002:a05:701a:cc10:10b0:1b5:e9d:c641 with SMTP id a92af1059eb24-1bc0acc7da0mr4052081c88.18.1797568646440;
        Thu, 17 Dec 2026 20:37:26 -0800 (PST)
Received: from hu-petche-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a92e5sm22728817c88.8.2026.12.17.20.37.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:37:25 -0800 (PST)
Date: Thu, 17 Dec 2026 20:37:24 -0800
From: Peter Chen <peter.chen@oss.qualcomm.com>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Cc: Xu Yang <xu.yang_2@oss.nxp.com>,
        "gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>,
        "Frank.Li@nxp.com" <Frank.Li@nxp.com>,
        "s.hauer@pengutronix.de" <s.hauer@pengutronix.de>,
        "kernel@pengutronix.de" <kernel@pengutronix.de>,
        "festevam@gmail.com" <festevam@gmail.com>,
        "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
        "imx@lists.linux.dev" <imx@lists.linux.dev>,
        "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
        "jun.li@nxp.com" <jun.li@nxp.com>,
        "advaitd@mechasystems.com" <advaitd@mechasystems.com>
Subject: Re: [PATCH v3] usb: dwc3: wait for the port to leave RxDetect before
 xHCI reset
Message-ID: <ayS4hLRyk2pFNQ-s@hu-petche-lv.qualcomm.com>
References: <20261216095703.1215657-1-xu.yang_2@oss.nxp.com>
 <ayOIvMlXvHi7H371@hu-petche-lv.qualcomm.com>
 <5ttyqb7m7d4d6k5dlqodyyfyyfc5wf2xxa6obz3656ctjqajgp@kmojzuiojitr>
 <aySWMp653s5Pm9Kh@hu-petche-lv.qualcomm.com>
 <aySaHgoSU8lkr-cz@vbox>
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
In-Reply-To: <aySaHgoSU8lkr-cz@vbox>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxOCBTYWx0ZWRfX8Gk4dI/3mR/M
 DOxqhXs8YMuiCGzUrWDLGm3dTS/z2fpwZixsRLoz6RKThKWHnBCDBC96nmwn1j1y42jc8n5rHkA
 vF9bMqdMRcL2cwkb1Jw0zLWLT2FU0ZOEArn6NRQ19ojjTkpKmKqrJnO3O2QMGhiZiL1hvii2Zgn
 YftD2XMP9OGO03qlMjZs52xnI8LMoJdkEbfjYpSl+DSp6lE7vq3COVu+b3cTPRV+PmeczE4dl7v
 OyKkTkPEBi3NmADDepvZyGD7Bb4ik0jOrPBt0VIMsxtADXyQTpc81EM1oXH7NOoeFgQw2NmbfaF
 iYiSEAAgwTTEDPtbSEyGEJhGTGMe0EvD+1RSMWinAP+XEAqzN853V3Cp1E/4spJeHedIs5yiA32
 2upVE/XiJz+YvzcKHq4OmTiXhBwhqHKfmH9nXTyWumVisJWCawrqXxDrLvMlxzPO7POpQ6gP8yT
 iXoE2atco8NzsQhyCAQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxOCBTYWx0ZWRfXxPViObNlaaaq
 30KE5mo5m53EhYSFMYCi4Zzh0n9CwVjq4QW8CiWTVy2OuNZeh8X+Tq/0PByv3WRGCNRXqun0gxW
 oelzkXk4hzpyQMIsPFopiM3v8jpEEbw=
X-Proofpoint-ORIG-GUID: n6RhLfxrVj6LEjWC92xNCFmjVCRZV3Lm
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b24b887 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=hEdfcAjkDTFuX0a5:21 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=DGreIBxERxXxc4WBkqMA:9 a=CjuIK1q_8ugA:10 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-GUID: n6RhLfxrVj6LEjWC92xNCFmjVCRZV3Lm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180018

On 26-12-18 02:37:57, Thinh Nguyen wrote:
> > > 
> > > After restoring PRTCAPDIR to host mode, I observed that the port remained
> > > in the Disconnected (RxDetect) state instead of transitioning to Polling
> > > within 2 ms, even though HCRST and RUN_STOP had been set to 1.
> > 
> > It is strange that the xHCI register bits HCRST & RUN_STOP are 1 without
> > software intervention, especially it is from power loss. I dumped the
> > related registers at qcom platform for power loss situation:
> > 
> > [before fsleep] USBCMD=0x00000004 HCRST=0 RUN_STOP=0 USBSTS=0x00000011 HCH=1 CNR=0
> 
> The xhci_resume() sets them. The problem is that it does so while the
> port is still in RxDetect.

Yang, after you add 2ms delay, when you see the PLS changes to polling?
Just after 2ms delay before xhci_resume() or after set RUN_STOP=1 at xhci_resume()?
I had thought before xhci_resume is called, so was I wrong?

> > > If HCRST and RUN_STOP are set to 1 during this period, the USB3 device
> > > will not exit the suspended state because it expects either a GoToU0 or
> > > a Warm Reset.
> > 
> > I suspect imx8/imx9's controller and phy's power are not really lost,
> > otherwise the link should be at disconnection state during system suspend.
> 
> The device stays powered by vbus and remains in U3 either way. If HCRST
> lands while the host port is still in RxDetect, no Warm Reset is issued,
> so the device stays stuck.
> 

If both of controller and phy are powered off, who powers rx/tx, how could link
is at U3?

> > > Yes, it will apply to all. The issue is timing-dependent and not always reproducible
> > > due to the relatively short ~2 ms window. It is easily reproducible on i.MX8MP, but
> > > on i.MX95, I can only reproduce it by deliberately adjusting the timing.
> > > 
> > > Based on my discussion with Synopsys support, it seems that the same behavior applies
> > > to other DWC3 controllers. However, I'm fine with limiting the change to i.MX SoCs if
> > > needed.
> > > 
> 
> I don't think the window is platform specific. After a reset, the
> controller only starts Rx detection once the phy clock is stable. That
> time depends on the phy, so other platforms may just not hit it.
> 

Do we need such delay at initialization?

> > 
> > Like above, I still suspect it is i.mx USB specific power state requires
> > this timing, besides, if there is no device on the port, you may not need
> > this delay.
> 
> We can't know whether a device is attached until Rx detection has run.
> 
> I'm fine with keeping this generic. But we should move the delay to
> dwc3_resume_common() right after PRTCAPDIR is restored to host, since
> that's where the window starts. Also skip it if there's no usb3 port.

If the delay is for waiting PHY stable, we may need it after PHY is active,
after below code at dwc3_resume_common().

		/* Restore GUSB2PHYCFG bits that were modified in suspend */
		for (i = 0; i < dwc->num_usb2_ports; i++) {
			reg = dwc3_readl(dwc, DWC3_GUSB2PHYCFG(i));
			if (dwc->dis_u2_susphy_quirk)
				reg &= ~DWC3_GUSB2PHYCFG_SUSPHY;

			if (dwc->dis_enblslpm_quirk)
				reg &= ~DWC3_GUSB2PHYCFG_ENBLSLPM;

			dwc3_writel(dwc, DWC3_GUSB2PHYCFG(i), reg);
		}

		for (i = 0; i < dwc->num_usb2_ports; i++)
			phy_pm_runtime_get_sync(dwc->usb2_generic_phy[i]);
		for (i = 0; i < dwc->num_usb3_ports; i++)
			phy_pm_runtime_get_sync(dwc->usb3_generic_phy[i]);
		break;

-- 

Thanks,
Peter Chen
