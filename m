Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796950926;
	b=XQmfW/UF4e6W18jkaTKMmuk1ThXXeS29Odu9PQbdmmwLVGcpmTnJpIzIQHOG7hipULI9
	 6qp3TeoLNGxL688R3jnO3dgYqQraDsDatpyxUbVN5a9Ayw3a4Qxfgoh7LEfcucEbSEJzx
	 OooGFmgYWxnIYeA0V/OmGO+TJknKPqFEhfGeYibFdHcwdHdgbhyDLbovMFEQdMqPdjOa2
	 T8Piskj7s3JpHX+7DM0ux3iX5AIYK2j3uXtRpZWe2jL695crjct/2MmmQZo69NiZsRmIU
	 4HhxKivoHo0yfeCpYG2wkwHVLbxVlpQvCOUDYTHRWIdt63wV5DblEyT04N+mKcoDJ0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950926;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=84gYdTXYr7c/TQKXfchxiWwoKZn2m7o2NDDVivjmnZA=;
	b=BA0BPjax3RMJBsIgLcmgmEN40O/YSqJTXG6Kdf6F9aC8+nzgw1vm1RGkgtcrlkOBMih1
	 9C4GoHB8+oKvs+swRqijuvZ2WYZpM1zoYTH2zg7tel4GKBKcTz8FU1LCRodN3NcfN3qYb
	 Q6jJ/Q0vSGH8/akVOiRbBjoJVy6A8Lgs/Zif3ljJn+MviL42KD6OoQYks04FwSBD7EiWk
	 ikrz7nXGUbv9mnVNaiRCwuZmAYqupMvLG4YARdUXAP79SLUIywSjz2WaS6Z0wWjvbiwH6
	 Xq0tfBARLY4hk7heDeTGINpb6b4WgOKiq+eWjMy9ZpberwlmQ+8BSWVVaR0RxXEirxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BG3apc5+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cjGDKUPW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8936606A327
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 01:02:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8936606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BG3apc5+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cjGDKUPW
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAMNeXq2667847
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 01:02:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=84gYdTXYr7c/TQKXfchxiWwo
	KZn2m7o2NDDVivjmnZA=; b=BG3apc5+rgU2VWaeKuG0/ZwQ8mm9w3gF6UqY6zoU
	h1aDytgqPd/Cu9BE6sVIWe2K/XZUhT8/Xr2TpX16qIjvb3lwRFq3H4TyFgnn3xy7
	aMacs5xK3eNAi4gQya4kUz9seLjffjOgqvhz2m2HOvSmrvP8F8ZUFCf+Fg9ZS02b
	5a6idtJ6ZMYlWQ5XrI/MfErM1QEou2AFyyHtch+ljXnrF3XOABPPLK5GTNRJf/rk
	Vyq9DweC677Pz4pwykLLtkCkvu9NMpKf1GAQAmYf+MIfPfHHbbakVJnhUQwohgtV
	1fffI1RVonzpp7cE7dMEytOVyNjQBnMmVjSmrbRsbOr2VQ==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jft7s3qre-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 01:02:04 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d5f0dbd5so435455c88.1
        for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 17:02:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796950924; x=1797555724; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=84gYdTXYr7c/TQKXfchxiWwoKZn2m7o2NDDVivjmnZA=;
        b=cjGDKUPWJQv3Kta6P6DpJd1CiMo9e+5h8i34YyXmyA4mDPeYKFcTJWXqdvBP3NQ2Mr
         CmZ7I5dHKvphqTlyiAErOZP2A2F3y6djxqEHSawX8Ba0+extkEmARIMjYvFvWh3Pn+Yc
         RUC/IIsrO1NqOpkPs1Xe0dghzkiC1oFoA1qGt+luabtNK+t8qZv37TnU0DBe8ra0ss0S
         ot4OkH9gxZIUFaU8B3KS7Dul48zjM2ZBp9xQ1DFu25OFonO7RrnUtZVzy23a3m/PwRVD
         vpdwtm+SoakynHjF8amlY2eg2VRtoomdMUSqHNBkMSyUDGVjPYPfzyO++a1gTGTPM/jo
         xeuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796950924; x=1797555724;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=84gYdTXYr7c/TQKXfchxiWwoKZn2m7o2NDDVivjmnZA=;
        b=fixU5V/0lskvvo/XXRKuWmMG/0nIl0UJPOGDvWjO0C64gxr59Bx/Ma3LL4sVm+DXue
         5n713updvdZIayVdtqeyXnlV8oMEFcwOj+TxnMTJSbSgz6d26mTdAXg4OYJLBO3Jq1Q8
         HY7AcHkEhm5Lyti/3CU3ygWqjPATTtnR6wX4mJ4qYickLY/phKNmyxFr0YckyFltncXn
         JBNzpnExhtK+q4X5+grY+60/h7cFfw3G85xVZMbUYIOfsWtOL4BIgmgJ6uJyh67EREoM
         ynJmiemGAQJ5DxJGzs7uTis5qq1vcKtWZX3vfEr+uR+/picf8jaevr7kvASsnN6GVaGY
         seIQ==
X-Forwarded-Encrypted: i=1; AL+hErGvak9GWerjNRFm1OAzy4msdIGXg95hwu8qruvdI5s8zr2w9ktTu1Y5J/V/ACVka2V675847Jr0iek=@vger.kernel.org
X-Gm-Message-State: APuU4Z/JKlSUTN/RozL0yoy3XKqirA2qyypfh4qBh6SgBUbJ/2Gt5sWe
	C6AXRE1jY3YuCFpxwQVGh6fmY2RJmXZIOJJ/QKwR/n3Lk/aVjCXsY2pnOiSIP9D2ke0fP/3WA80
	Z44hQo5usuiJmDG6Erm01dDh3Bqpp8bE4AmVF+d7me2N1SkvA4R8k5q/lvCdnevU=
X-Gm-Gg: AZFdTZdDOQZ3cMJjd5AnIIeY+CxpYPX4AJRevlhQRilY0qh5HQ6msgIs81TjgUapb/g
	8Poxb6DsNffN9QVU7+6xEE1Bxg2vQcoL5xel8Uco+4cx3wDuPn96gpG7cG4n0peF867s29dlNB4
	li67PSGUxba01Kxbd8oPABW1FdGBWSDktRa40J/nS76QqZPMGMf/vXvmcYMZSh1EZbrwmxLLffQ
	wg4uQy91MOeRfslscv6wAi5kZ1GXpqaxeTREiHjzo+gAnwRJ7WMPzwBwpRCiKSZECdopGcB1Mc3
	1/p9rqUSMHEupeR74pEj38zb2eWUZDh05mjgPYe7ZL0qt3upC9qlN62dr/zdCNJw/3e07aB4LVf
	VmFBGUCvCcP34ZSZ0CzKoc1thxMXXU/1XufiNKfXA4u+LaND9mng5a0Uc5D/b34p+0J+NBm1amO
	BVMS25qI7adi+JOrE1VYiyDzM=
X-Received: by 2002:a05:7022:7f13:b0:1b5:2988:eba7 with SMTP id a92af1059eb24-1b614f3474cmr1053466c88.41.1796950923967;
        Thu, 10 Dec 2026 17:02:03 -0800 (PST)
X-Received: by 2002:a05:7022:7f13:b0:1b5:2988:eba7 with SMTP id a92af1059eb24-1b614f3474cmr1053438c88.41.1796950923463;
        Thu, 10 Dec 2026 17:02:03 -0800 (PST)
Received: from hu-petche-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618941210sm203454c88.2.2026.12.10.17.02.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:02:03 -0800 (PST)
Date: Thu, 10 Dec 2026 17:02:00 -0800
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
Message-ID: <axtLiLLXTp3zLQNp@hu-petche-lv.qualcomm.com>
References: <awZoaJ6Wlfuxvuit@hu-petche-lv.qualcomm.com>
 <axDSf7Fdaht9Qd9D@vbox>
 <axFVN1Hexh9T9WmH@hu-petche-lv.qualcomm.com>
 <axIqBQ5A2xrEd4XD@vbox>
 <axTjD5Ha5j81qjRx@hu-petche-lv.qualcomm.com>
 <axcyYOwVbbxyQfiF@vbox>
 <axfCYColv0KJx9YJ@hu-petche-lv.qualcomm.com>
 <axiumpTbLkCCiywh@vbox>
 <axpkJd66_QLQirsM@hu-petche-lv.qualcomm.com>
 <axsuvhLSHacp7sva@vbox>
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
In-Reply-To: <axsuvhLSHacp7sva@vbox>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAwMyBTYWx0ZWRfX6Pu26vi9uXdH
 JnxjDOLpWtV8Nt7ZwyCtAt6HSQENoJIqIJVg3+ZuL1dJHr9TQ85XnpRTz3BJ96HJ1bNaRBnup3C
 8rEXTMY+LFz7bMmybA0v6Nk/riTuGCewyMrlpXaa/s5VyA/Inl1LrKUCNZ3mc5SbTuzqD4tCAX/
 jHjru9lzAgD3xOtaF8CRoZfu3kxNmqVShvuBmqQ9XH9A41w4cjunbN5TryWo1gMwo/M29I+2tWt
 UiWi60tfGZhVdcE9coS9yCU5u6nAtGgxcqXEyxXUV3yz0C3g/PUCj3dNLxkkkHn0XUrKtf4Zh7Q
 U1UiFgezuP1/XoZS7YtGbpXMGp/9rKfOIv3xq5Z4l1rp7S8vcFKXlz8Ji2hMXV3fe/lLQlIFeQf
 EszWpm6xRtKmB7LPsEE6ka7DHCsPZ+5V8Zb+VFS5Oq5nquOAf4fxO/1ZT27dH9/h9IpbNQTc07W
 pL50UTkuGRsPe7CgtrA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAwMyBTYWx0ZWRfX1GDKQL7QKwSf
 qIl+nkRKHFRwFR45tApPuzr2fuIMj03+FuwM0A1xYUp/sK6WwgastfL/NQsxHgZtaTs18XKZHAQ
 8R0JCrMjrQ+OWBH3SXjCUQbiHfTWzb4=
X-Proofpoint-ORIG-GUID: dCzq3xoTY8r0F9eY0AOqcQ1kBPXaX_2v
X-Authority-Analysis: v=2.4 cv=FuaQbGrq c=1 sm=1 tr=0 ts=6b1b4b8c cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=-QgIsUAkWJVZ1cFUSf8A:9 a=CjuIK1q_8ugA:10 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-GUID: dCzq3xoTY8r0F9eY0AOqcQ1kBPXaX_2v
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110003

On 26-12-10 23:29:32, Thinh Nguyen wrote:
> On Thu, Dec 10, 2026, Peter Chen wrote:
> > On 26-12-09 02:25:49, Thinh Nguyen wrote:
> > >  
> > > @@ -2881,6 +2884,22 @@ int dwc3_pm_prepare(struct dwc3 *dwc)
> > >  {
> > >  	struct device *dev = dwc->dev;
> > >  
> > > +	/*
> > > +	 * Prevent unwanted system wakeup from connection detection when no
> > > +	 * gadget driver is bound.
> > > +	 */
> > > +	if (dwc->current_dr_role == DWC3_GCTL_PRTCAP_DEVICE &&
> > > +	    !dwc->gadget_driver && device_may_wakeup(dwc->sysdev)) {
> > > +		device_wakeup_disable(dwc->sysdev);
> > > +		dwc->wakeup_masked = true;
> > > +		return 0;
> > > +	}
> > 
> > Return 0 directly here may break below path, but it is tradeoff:
> > - Return 0 here let glue layer has chance to change wakeup setting, but
> > may increase system suspend/resume time if dwc3 has already auto suspended.
> > - Do not return here means glue layer may have no chance to change wakeup
> > setting at glue layer.
> > 
> > 	/*
> > 	 * Indicate to the PM core that it may safely leave the device in
> > 	 * runtime suspend if runtime-suspended already in device mode.
> > 	 */
> > 	if (dwc->current_dr_role == DWC3_GCTL_PRTCAP_DEVICE &&
> > 	    pm_runtime_suspended(dev) &&
> > 	    !dev_pinctrl(dev)) {
> > 		dev_dbg(dwc->dev, "at %s, dwc3 auto suspended\n", __func__);
> > 		return 1;
> > 	}
> > 
> > Except for above concerns, I agree with other changes, and I tested the changes,
> > it works as expectation.
> > 
> 
> Thanks for testing.
> 
> The return 0 is only needed when the sysdev is the parent (e.g. dwc3-pci
> on Steam Deck). Otherwise, we can still let dwc3 stay runtime suspended.
> How about something like this:
> 
> 	/*
> 	 * Prevent unwanted system wakeup from connection detection when no
> 	 * gadget driver is bound.
> 	 */
> 	if (dwc->current_dr_role == DWC3_GCTL_PRTCAP_DEVICE &&
> 	    !dwc->gadget_driver && device_may_wakeup(dwc->sysdev)) {
> 		device_wakeup_disable(dwc->sysdev);
> 		dwc->wakeup_masked = true;
> 
> 		/*
> 		 * Don't let parent sysdev (e.g. PCI) stay runtime
> 		 * suspended so it can see the masked wakeup at suspend.
> 		 */
> 		if (dwc->sysdev != dev)
> 			return 0;
> 	}
> 
> If that looks fine to you, I can send out the patch.
> 

It looks fine to me.

-- 

Thanks,
Peter Chen
