Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800159;
	b=VCZmanFFsUemtz8RTKA+k67dwUfYgMfWQjTE4E1kaYtq+6xJFInloO6LUAfu2nPY2yIX
	 Sr/9/pV4QBlxrzmnHGk++ukWF197YyvVjIOxDDiP+Bpn9Hw1mQgYMlyieX4Md6mnntsP0
	 fEZcP359QcAm6ADtqVEAlU6TNSZ362oCIV3LxuH0lmNM9aolwZ/d8REr5yoKCvuUSdsXG
	 HKuDU0IvHTwoZ36Wf0bQz7WD7l4Xrsj7y4tdlw735BUPnWBbyCkh2eorKquaehJy+BNUv
	 EvF4E9NJw6TGu+Oxj7cnvepUOSIxjaBJGndW6USl13f1irPmYgXW7OhVOyCrNqU+GuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800159;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yVAuQbQ2Nph/sVp+sAHgB2mAHZyRdo1dhullAW1xdtI=;
	b=1vwtmPf+a92yK9iWT2S7RLJ9Pai3CPKRoge98QlwGG6PClQBg0VCUgJWtI17NmPhtOnn
	 lpoXflJncA12Lzyz1S9gwACToCK7HUxgN9N7ALw0yPqiE+Ed97O6egyo/cBxY62UH6Te8
	 Vo5aKNdS3B1WZ1KWL4zjGc+itz/xFbHgYhrzwsFzqTTBadkv+Wf7F9PbYCwja4FtU37AJ
	 6o7uILnTOzx+7VRk/nEHEjozZdIWLth4/ifge7H3wxsNwYaynMDVB40jwROQEWjHWPzqm
	 mBqo8ebSKYNJ4sCSSHCj8w+9XM0+gkC6maCFM8GyaJmffdG3m/3onquPmSVeL41/79g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CQbtBdIu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ReM7CdgA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57AC7606A31D
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 07:09:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57AC7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CQbtBdIu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ReM7CdgA
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B94Cen93466602
	for <linux-usb@vger.kernel.org>; Wed, 9 Dec 2026 07:09:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=yVAuQbQ2Nph/sVp+sAHgB2mA
	HZyRdo1dhullAW1xdtI=; b=CQbtBdIufCwYE9cBAD4nieUUFthAARPIHNto/1Ps
	LSRBKGIHRP24uu09StX/V5NSoE017bNVDHmjFTq6gEpKeKbhnQGj2N4hKcT0kPQJ
	IQa+4nLtR/IW0Nx2Q/LEv6FfTyXt91fC34bt0zcJc/J5eOhNCE/FZ/zO/cOa7xLV
	f/G2LRnsMUrc/L84XSlFYpRUQ8pdwWlpzLhyWdMS4monHb6oTOho+8z0GxBlmS3y
	McJ/AtwZ9QVWQE+TIl1kkGKyoXYyoFd8+uOqYPgb+4TZTpbQEvOEu6XWMDOb3NEI
	gbzNUmaR6jIubnl/V/2EUXE53cNgwZ0Ttq5JiENT6x6j2g==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerh923qp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 07:09:18 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f021f3a9ebso510185ad.2
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 23:09:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796800157; x=1797404957; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yVAuQbQ2Nph/sVp+sAHgB2mAHZyRdo1dhullAW1xdtI=;
        b=ReM7CdgADL9pzKH3GR5WSN36280qSJfBR4s6Uozpp6VEf4smfA2vh+LWvjUhEqG4XH
         2pVSdsXcauEkrKY6OkRh6j4jW6d/FA0sLsMxGOv60M8VrOSegTAvwDGq8JBXDtSvatE7
         hIbm2qLS+6U3w/KHJ2xRK4nT51PXRCYs/wVJ/6x7poBr0MvrDRgLxZcVFgG5ep+NUwlH
         OTki3zjoXCuPAbP2x30DpSib75BgKZEFv4vd76zlt942M4pHbrYuhMI1zxGzBE6JAkHm
         NSByEttzwcvDKRFphnTICZfFEFVpINu05Fl1Rh+we4sMdZ3S4Muq0Bf5scWIY+fV2HKc
         cT9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796800157; x=1797404957;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yVAuQbQ2Nph/sVp+sAHgB2mAHZyRdo1dhullAW1xdtI=;
        b=za6sVKYhaUWQQpiiNMMilLG8zoF5BQcmqhBZYXdbpBsKxbpLpwJn3ismQJxdMwjDxM
         7LDTZWGcrdq089DDsyQ1uAusWZBt3izRCXLfzU1mUw2I+YfDphrkoQq+z3C+WgxNwUgr
         UKAsqO8eSZv9hN3atuONDeHo6pFlW57ReDjbcfGwjfThH4g123dHdtGhniD1+hAWpWye
         hkeDiwHyN6FeNYrzpf78iQf9i09DAoYCknrBTUN1S8p3iaC3KxsPhd09u7opyu6eqmbC
         Mqm9bwEdpA+v+rWmH5x6VEum6DHOPckisV3wZ2Biqkp/utnDYJJVxdLgN6epKerqnyW/
         yCWA==
X-Forwarded-Encrypted: i=1; AL+hErF2Ro0JLnCNydMwrwPVlrG1AYrhyB/c7gpdtQH1DOF2jrUqcdlgXuQRCpIRjzSsCuIVkS8R4PJNoEg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+TmRl3806TNbXrNO/wrk6ILphEGJ7+DdksW7AnoGVrBVP24rCo
	2aSvjZndUljhcrpuLhYYTNGYMrivoULfYC3myPFwrlbQTKQb9GVgzghSOMV30LvVEACh++zEWcF
	DDNWGsF1rVd+9Vm9bwCwypc3qmvA3liQ2a8WiLTN00gpQwxWS9YGoHW6MaeTNbyA=
X-Gm-Gg: AZFdTZd2hcxNLQ3irQ5/xk3fUQGUaNMXtCry7N6bOQk7bELheOhiGWjB11seGzFDh9Z
	wvVvhqYmu89gI4bju0JmWPTiRirUyz0ii9z2SXbJfdxOKkM0l5qXvWHP7FkVHjlgAZSttF/Qg9B
	4UQkMUc3kf7HZiKiTD37hp3AdJbsaqfizYHI2oBLWfW5Q3hJbAxluAL/Q6AwGxIE1j6cSadPvHX
	hT4FjXmrL0VE2c3zzqIuYXK1itUKju4KCHCywfWM6ayUEU1p/KXdhIW/Tf8M47kzm1vJ/cQbVSj
	ktj5RTdsys/wNSRsB/94gMtA7lxAiSBf/GrB3daTErLFM756vhoEVVO5bAbgaoaVWNfwUPaCpoO
	s+xUOttPo9nXnoeS+zAPzG0INo1NW2FReaBN5qweEiFKrvw9Zw03p1IJ2SfwnNm6OuCMy7CQwtf
	GKhT5C//7EqSBIxgM3co1bn0+don3n7edZqWteGlRp+4EfPPQAn9qSwdrSniUtFCPTahCQ1oZ+C
	tZVnR9ZExPIIh5/8awVYDDl65Wz
X-Received: by 2002:a17:903:19cc:b0:2ef:ef37:bc50 with SMTP id d9443c01a7336-2f42c706773mr30963385ad.2.1796800157165;
        Tue, 08 Dec 2026 23:09:17 -0800 (PST)
X-Received: by 2002:a17:903:19cc:b0:2ef:ef37:bc50 with SMTP id d9443c01a7336-2f42c706773mr30962895ad.2.1796800156692;
        Tue, 08 Dec 2026 23:09:16 -0800 (PST)
Received: from hu-vishsain-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3de7f2sm9740925ad.47.2026.12.08.23.09.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:09:15 -0800 (PST)
Date: Wed, 9 Dec 2026 12:39:09 +0530
From: Vishnu Saini <vishnu.saini@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-usb@vger.kernel.org, venkata.valluru@oss.qualcomm.com,
        Jessica Zhang <jesszhan0024@gmail.com>
Subject: Re: [PATCH v2 1/2] arm64: dts: qcom: eliza-evk: Enable DisplayPort
 over USB Type-C
Message-ID: <axj+lWaeRHA7An7o@hu-vishsain-blr.qualcomm.com>
References: <20261127-eliza_evk_display-v2-0-e4223634aa2c@oss.qualcomm.com>
 <20261127-eliza_evk_display-v2-1-e4223634aa2c@oss.qualcomm.com>
 <e6821ce4-054d-488d-99cd-86853dffaba7@oss.qualcomm.com>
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
In-Reply-To: <e6821ce4-054d-488d-99cd-86853dffaba7@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=U5sHnuru c=1 sm=1 tr=0 ts=6b18fe9e cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=_FFt_s6FSXaiRg6zZrwA:9 a=CjuIK1q_8ugA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyNSBTYWx0ZWRfX9poLEthfcAn9
 daFx2arjN1eVV0jjfj0KwYhJmQjC2Je0qMHMpGVOyLMeSIIjWniQB1oIBzQ7BrcvhSfAWsxtCBO
 bQcgEKM1Vc9apmgi2vC7ZfjUTbzHh3/g7FUAbbWLS6FTaTBGUlw9s/Xisez+NxK61KYM3Qp4HYE
 FB+7tprf/ThF9K/dlbTiOOFHckbXXlo+hc41alQvfsbE4vsmmFPrrA9qKBI+eINRYaB2wW9vLrc
 F/FILR1qSi+r8FstLhOhX0CgabpCjz2bwKaKJZUW+++9mH+dy2ibokQhHNzLw4rloFcV+ZyjKGl
 NjNRMdDdqsj4KvSFDXmSNLWqzwzWwj3Yj0TCX5VVaIG6x/ekm37iDttz5ANI+y/G6r6Pn/SdU00
 Lgj2XR8TATCuT6sQz86cWWNGqlYEHBvOfLI1o537fWmVDz1qTVioENjKkxirCZ13XRteeE60vqw
 jkBP7blIQST/YUg5ADA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyNSBTYWx0ZWRfX7qVn5Q1M5yFp
 164mr6DBysDo8/3HkHLwvGw7EnGY0SXqeR95nU56VtfMc3gV4Mb+N0BCgFI85W7OMk8uOO8acQn
 Pb5V0wvsF7q/SBwyaiPfPLvZWL7BXD8=
X-Proofpoint-ORIG-GUID: MJl0wgr2-8N_s4VA23DHZJLsxLDGN3EW
X-Proofpoint-GUID: MJl0wgr2-8N_s4VA23DHZJLsxLDGN3EW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 suspectscore=0 bulkscore=0 malwarescore=0
 priorityscore=1501 impostorscore=0 adultscore=0 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090025

On Fri, Nov 27, 2026 at 09:31:11AM +0100, Konrad Dybcio wrote:
> On 11/27/26 6:23 AM, Vishnu Saini wrote:
> > The EVK routes DP0 to a USB Type-C connector driven by pmic_glink.
> > Enable MDSS and DP0, and describe the SBU path needed for DP alt mode.
> > 
> > An onsemi FSUSB43L10X on the EVK board routes the DP AUX pair to the
> > connector. Model it as a gpio-sbu-mux, with enable on TLMM 177, select
> > on TLMM 178, and L17B as its supply.
> 
> [...]
> 
> > +&mdss {
> > +	status = "okay";
> > +};
> > +
> > +&mdss_dp0 {
> > +	status = "okay";
> >  };
> > 
> 
> Please keep the label references sorted 
i will correct this in next revision.
> 
> Konrad
