Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719205;
	b=pD/6rorDCBd3r9JBjZearptLs2kdWKGbkadz6tbu+sIQhANBsYQ9dO4v+n51eZxvVsfn
	 bLBobJGW6uk5rhsotmpQpwtCd1MzR2fSzaEyQeeS7+KI2g6y1YyPW6+mM2zwE34v3jcvX
	 EUxgCr6PAhMxLAlr4tbjVR0hIXDtrzRCWDVQQZvLMt5KEmFQdHBnWpEjZQDrMKijPqbN2
	 w9rqg6qIaFDcfM57NzaQ5wR9gxzcwx9WftktxBdDrLfsgM2Id1MNVvPKu+O9ZNCHxG7T8
	 XNqtPJJHpKJoa2/mO9mcXmeiFJveafJbczcuJ9wqhPvnT8MqVMHl3OPasHujsML6xQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719205;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SkTnoQ5Uwf0wBQlcsXA4KQlehad+KvHAsd280gKpYRs=;
	b=i8i0/usFABA4gFqeoh5T0geP3u/H80fdiP2AEy7TX6onVTePoj9Y/YcWvZrf5+1AdRnr
	 evRoXxcHKQOT2ZHQUP8dPKan2SK59hTOghG0BViwnHpyM1AzYdSxPNXcR3T74dLnPQuTu
	 OUNCvEdF8H2VA+zsUxuvvX/cdGqSiUlQfYK0D4h8ITJitat7HHpzEU4b2ieyaKyJoVvgZ
	 YVW7c0hRLk6NBgKBjOl/NvS1XbddyEt3X8qAg3vpOnBJaXc7RYR+5w3vphP2C+uHHvPQ/
	 mf7w0ZnFaQfblFHR1BeBv+fSPFxYIQlWQuuALngDe8U3gaQR1KBCFhcQ0VNz+8g5dNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fUhkLm81;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YsG6mD1v;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39919606A685
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 08:40:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39919606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fUhkLm81;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YsG6mD1v
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B87OEHc1432282
	for <linux-usb@vger.kernel.org>; Tue, 8 Dec 2026 08:40:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=SkTnoQ5Uwf0wBQlcsXA4KQle
	had+KvHAsd280gKpYRs=; b=fUhkLm81nztJNYt1jILqlzN1MhlDzbYilxWUrMGZ
	13lGLY3WEr7Ygfsm6cKM7vfpjr+JuYcx2DoEOrP+AVOxT2y9PI0fWSRcUgLb/m16
	EDmI0iiH9HNYOls27UU2HckAbvpWoycnlC8sSPrCbGatnaDARKL0iXpvrouG+u6L
	gbmWaxt41sEZBCT1ZUs2f32ZCL9SCTZ4W+U4WiVn7axhiRn4n2vmUTCGCGPEHbDw
	MyWGXY8PPRWj7RnPJwKFPngYS671iO/08Y1+E9pqzp1UCsbn2IYnc0GQgVKuSScd
	m2PE5KMtNVBSPtFGAcZjSYP7Dfb2iE94zyccdLAZ3lOc0A==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedfp89g2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 08:40:04 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3869865a304so12346412eec.0
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 00:40:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796719203; x=1797324003; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SkTnoQ5Uwf0wBQlcsXA4KQlehad+KvHAsd280gKpYRs=;
        b=YsG6mD1v3rfCkjgTJOL1J4tnWdwpgFt8qfkYLIPn/dua0lCl1ZuZ96tILRFG/SMeHF
         jip6JDxe/vIYVrZH54R7UPWdDbH5kPr82HRBB3KlsUOxZdtSsVY8lE4masM3IylKMmrx
         bF7q+xEPX5wvhXNilrSXC3gH6JmHkTiuYQ+EBhfNI2LDIyRUYu7pZftJ89ghaS7cOixv
         4IlSkEpKkjK+11wz5che/qappsZw4UD47YbXKFKIxYW9IrNMk/mP5fv0gL4nLebHtGdr
         VA8L5G0MyBukW6Z21R4cTd3HtE3uWmvzxTydjdThFGMRnC+NrB1muPOnCAR5CsEjOkqO
         TLJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796719203; x=1797324003;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SkTnoQ5Uwf0wBQlcsXA4KQlehad+KvHAsd280gKpYRs=;
        b=q1/bZ3WGDFbfT6glPPpV7vK/6TWOyNWmEq36U2i+tBuM4h4ntoLqD0tAZgX/0DuLFH
         r34OpyY0Fh7Nh2gfnQwY2BB5jaFeDO+lE4IzDNZ0y72DJMaM3W46RbE57ydNn7CpBZ/d
         u/gqXWDpoKaknmAOoz5riwvIOZlAFLUuemNLQfvr9XrMiDufFEKcK2Fff0e3VfhgpwQQ
         9phfEYJ4+aivGLiiN/FCYQwSf4dWA5PgWSxXC8M90mCRT2vkKlB973T8YKXvNYAMjEJJ
         mVVz01iPUULWwomY8WnkApas7+QBA5d45pyCruraU0b4Ko3cP1hCbk3BKP+bg/r8XQn0
         wKBg==
X-Forwarded-Encrypted: i=1; AL+hErG/jbYolfNRXNKUo+ER4HxzV53pMZVVtJth6ICMkYr5waynpEVZQ0LZLiII7yNRww7mSwZco5WUuu8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIUZ5OOa4PJlCcx2EMMfpjw4ff1S53REUpJixDuUWVsqFtXvoY
	KDzjTH6rDF0WXN7SaaeDemprapvWKUbMJvlwxIOTJJtPpBPzCs9LCIYdMY5nwLVQajyrNjrmAv8
	wl8xbpi4aDgwexkPwZ/VN0/LJDeUewCR5tbcQMVLFRn8FIbaaKWJR4wV8t7XdaGg=
X-Gm-Gg: AZFdTZcv+sCiXNfIxPDBOgzxjuJ73WoFXxjGCZJ4CKSngL1u3XLybk53t6JBIr2YCMm
	/xBlR3cSwPiPxWQdN37eiix38FkfG5P84daP7Fj9vDK4aYcc7QcebnC28z0gtDimIz1Mpg5H/TH
	HT7/kqiheSGThh66DUTHMvf4/vrGh0GJm2s0043J38/EN5s/ILiILVj40r+CfkVAgRXG7etNMuE
	N7EIYWwa/ieJQWr3uwP48BXNWk8AHN0rgoEjSrkH8Acjitixvr/EiOdE2yhgdOfc7d1oSkL+k5n
	cd9ouBIdU6D3kqdtIIi57Tb9qNcHTgwSx4kFELimdk748LByXCSJABCIR8rXxturKpX702WQxM7
	gop2DiV/c+6YBhGLwDUM4z+OKqBw+pxGYNKme5ytFcaZNmE+JQG8K06NBAGmZNqg/APfLjktDDX
	y96DpMLV6vwKEAJo/kAk5Y
X-Received: by 2002:a05:7300:dd46:b0:381:9593:9984 with SMTP id 5a478bee46e88-3875218c5d7mr12549292eec.37.1796719203506;
        Tue, 08 Dec 2026 00:40:03 -0800 (PST)
X-Received: by 2002:a05:7300:dd46:b0:381:9593:9984 with SMTP id 5a478bee46e88-3875218c5d7mr12549271eec.37.1796719202847;
        Tue, 08 Dec 2026 00:40:02 -0800 (PST)
Received: from hu-petche-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm77419631eec.7.2026.12.08.00.40.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 00:40:02 -0800 (PST)
Date: Tue, 8 Dec 2026 00:40:00 -0800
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
Message-ID: <axfCYColv0KJx9YJ@hu-petche-lv.qualcomm.com>
References: <20261110092157.2989350-1-peter.chen@oss.qualcomm.com>
 <avUMs981FKk7Kr3a@vbox>
 <avV0Y5dLG0HOD1ny@hu-petche-lv.qualcomm.com>
 <awT8VH-ZccQXmw-G@vbox>
 <awZoaJ6Wlfuxvuit@hu-petche-lv.qualcomm.com>
 <axDSf7Fdaht9Qd9D@vbox>
 <axFVN1Hexh9T9WmH@hu-petche-lv.qualcomm.com>
 <axIqBQ5A2xrEd4XD@vbox>
 <axTjD5Ha5j81qjRx@hu-petche-lv.qualcomm.com>
 <axcyYOwVbbxyQfiF@vbox>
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
In-Reply-To: <axcyYOwVbbxyQfiF@vbox>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX7u9X270bsknm
 VBezkR/NUUNo4Cc7sFwthM0fFOQwMTCqI6DSsKMs1JBcN2EiCsMZhI367xjcewzXstUPom1487N
 gOubya7eoRHC7ZrVCFDxYiiu7AtfGnE=
X-Proofpoint-GUID: RKcynCLzdSk2W3gMFd6EyeIFZ7I6QSWr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX7DFfaNLyHcmY
 2NYBnUR+E7xszz0J1T0y9PC5XJnpnjLGgRCiHZVWRiXPJSv6DsIvLnpnaTv3UqkNUr1ys3qxsL8
 gcrMtsE11yLi0fBMHnGcy+FFU+5/c16zJ2nG1DZFMhf/9xb53XRMO8rXaTypaGm0BQLm8YMQ3MF
 rotbh6lSo0kuVsk2mZvBkOxOo5nMexzkacKiyniarMTJIEhnr4K3waqc85yThNgonrc1r/ZgTHJ
 +cKCmELhH1FGMpl3zdg47adaLC0jbDPEzO7nnX4WqgAAHpPZ1hF6qEadh2WtgmDD/Mw426G6o1D
 /CqMJ4g7YynyuBxD5gTzCjvDUDvzJ8EPZVPtfeT6fVpOx9EDzSQ/8ZTl9deeE1aEU36Qy4gUA4O
 g19iY2L8M56q1HAeQ+7Y0/dEvo2E+7sdKHSY9i0fty6Ya1I4J63NmnDFRZHUGJujU8kELFMxGwT
 9tz1kYkhx8oRgGMKg4g==
X-Proofpoint-ORIG-GUID: RKcynCLzdSk2W3gMFd6EyeIFZ7I6QSWr
X-Authority-Analysis: v=2.4 cv=CLG/zhrD c=1 sm=1 tr=0 ts=6b17c264 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=-MlVcqyUy9f3GUnlWD0A:9 a=CjuIK1q_8ugA:10 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 bulkscore=0 adultscore=0 suspectscore=0
 impostorscore=0 spamscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080030

On 26-12-07 23:35:42, Thinh Nguyen wrote:
> On Sat, Dec 05, 2026, Peter Chen wrote:
> > If the sys_wakeup tracks default wakeup setting:
> > 
> > - At device mode, if the default wakeup option is off, the wakeup option 
> > can't control it at gadget start/stop, the wakeup option will be totally
> > decided by user option (/sys/../power/wakeup), could you accept this?
> 
> Yes, that's the current behavior.
> 
> > 
> > - At host mode, the user decides runtime wakeup setting and we don't need
> > to block any wakeup setting at code, and xhci follows dwc3 core's setting
> > at pm_prepare(), the sys_wakeup isn't needed, do you agree?
> 
> Yes for host mode. The wakeup restore in dwc3_host_init() can be moved
> to dwc3_gadget_exit(). 

We can't do such move if you want host's default wakeup option depends on
sys_wakeup value. When the gadget driver is bound, switch device to host
calls dwc3_gadget_exit() first, and dwc3_gadget_stop() later which disables
wakeup.

> sys_wakeup is still needed in device mode, since
> wakeup is disabled while no gadget driver is bound and needs to be
> restored on gadget start or when switching out of device mode.
> 

I still concern that if we need to change wakeup setting at code
for device mode, it may conflict with the value the user sets at
/sys/../power/wakeup.

Current situations are like below:
- At device mode, if sys_wakeup is false, the wakeup is decided by user.
If sys_wakeup is true, the wakeup is decided by code logic and user's
input (/sys/../power/wakeup) could affect it.
- At host mode, the wakeup is decided by user.

It is a little hard to understand and maintain.

For the platform who set wakeup option default on but have problems without
gadget driver is bound should be fixed at platform level, eg, keep wakeup
option default off, and enable it after gadget driver has bound if wakeup
is needed or some platform level judgement code changes. After all,
the /sys/../power/wakeup could be changed runtime and user still makes problem
occur. 

-- 

Thanks,
Peter Chen
